// Dart imports:
import 'dart:async';
import 'dart:math' as math;

// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/components/indicators/segment_progress_indicator.dart';
import 'package:uikit/theme/color_theme_data.dart';

const _indicatorHeight = 4.0;

/// How the pages of a [PagedSegmentProgressIndicator] change.
enum PagedSegmentTransition {
  /// The next page slides in from the side (the default).
  slide,

  /// The pages turn like the faces of a cube, as stories do.
  cube,
}

enum ProgressIndicatorPosition { top, bottom }

class PagedSegmentProgressIndicator extends StatefulWidget {
  const PagedSegmentProgressIndicator({
    required this.pages,
    required this.onPageChanged,
    this.currentPageIndex,
    this.progressIndicatorPosition = ProgressIndicatorPosition.top,
    this.showProgressIndicator = true,
    this.autoplay = true,
    this.autoplayDuration = const Duration(seconds: 3),
    this.onComplete,
    this.type,
    this.tapToNavigate = true,
    this.swipeable = true,
    this.indicatorPadding = const EdgeInsets.symmetric(vertical: 8),
    this.transition = PagedSegmentTransition.slide,
    this.pageDuration = const Duration(milliseconds: 300),
    this.pageCurve = Curves.easeInOut,
    this.fillDuration = const Duration(milliseconds: 700),
    super.key,
  });

  /// List of page widgets to display
  final List<Widget> pages;

  /// Current page index (0-based)
  final int? currentPageIndex;

  /// Callback when page changes
  final ValueChanged<int> onPageChanged;

  /// Position of the progress indicator
  final ProgressIndicatorPosition progressIndicatorPosition;

  /// Whether to show the progress indicator
  final bool showProgressIndicator;

  /// Whether to autoplay through pages
  final bool autoplay;

  /// Duration for each page when autoplay is enabled
  final Duration autoplayDuration;

  /// Callback when all pages are completed
  final VoidCallback? onComplete;

  /// The fill color of the segments, as in [SegmentProgressIndicator];
  /// `null` keeps the dark story look.
  final SegmentProgressIndicatorType? type;

  /// Tapping the left / right half of a page goes back / forward. Turn it off
  /// when the pages have their own buttons and fields — a step-by-step flow
  /// driven by [currentPageIndex].
  final bool tapToNavigate;

  /// Whether the pages can be swiped. Off, only [currentPageIndex] (or a tap)
  /// changes the page.
  final bool swipeable;

  /// The space around the segments.
  final EdgeInsetsGeometry indicatorPadding;

  /// How one page gives way to the next.
  final PagedSegmentTransition transition;

  /// How long a page change takes.
  final Duration pageDuration;

  /// The easing of a page change.
  final Curve pageCurve;

  /// Without [autoplay]: how long the segment of a page that opens takes to
  /// fill (it eases in and out).
  final Duration fillDuration;

  @override
  State<PagedSegmentProgressIndicator> createState() =>
      _PagedSegmentProgressIndicatorState();
}

class _PagedSegmentProgressIndicatorState
    extends State<PagedSegmentProgressIndicator>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _timerController;
  late Animation<double> _timerAnimation;
  int _currentPageIndex = 0;
  bool _isTimerPaused = false;
  bool _isTimerRunning = false;

  Timer? _tapTimer;
  bool _isHold = false;

  @override
  void initState() {
    super.initState();
    _currentPageIndex = widget.currentPageIndex ?? 0;
    _pageController = PageController(initialPage: _currentPageIndex);

    _timerController = AnimationController(
      duration: widget.autoplayDuration,
      vsync: this,
    );

    _timerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_timerController);

    if (widget.autoplay) {
      _startTimer();
    } else {
      _fillCurrentSegment();
    }
  }

  /// Without autoplay the current page's segment fills once, as it opens.
  void _fillCurrentSegment() => _timerController.animateTo(
    1,
    duration: widget.fillDuration,
    curve: Curves.easeInOutCubic,
  );

  @override
  void didUpdateWidget(PagedSegmentProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.currentPageIndex != widget.currentPageIndex) {
      _currentPageIndex = widget.currentPageIndex ?? 0;
      _pageController.animateToPage(
        _currentPageIndex,
        duration: widget.pageDuration,
        curve: widget.pageCurve,
      );
      _resetTimer();
    }

    if (oldWidget.autoplayDuration != widget.autoplayDuration) {
      _timerController.duration = widget.autoplayDuration;
      _resetTimer();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timerController.dispose();
    _tapTimer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    if (widget.autoplay && !_isTimerPaused) {
      _isTimerRunning = true;
      _timerController.forward().then((_) {
        if (_isTimerRunning && !_isTimerPaused) {
          _nextPage();
        }
      });
    }
  }

  void _resetTimer() {
    _timerController.reset();
    if (!widget.autoplay) {
      _fillCurrentSegment();
    } else if (!_isTimerPaused) {
      _startTimer();
    }
  }

  void _pauseTimer() {
    _isTimerPaused = true;
    _timerController.stop();
  }

  void _resumeTimer() {
    _isTimerPaused = false;
    if (widget.autoplay) {
      _startTimer();
    }
  }

  void _nextPage() {
    if (_currentPageIndex < widget.pages.length - 1) {
      _changePage(_currentPageIndex + 1);
    } else {
      widget.onComplete?.call();
    }
  }

  void _previousPage() {
    if (_currentPageIndex > 0) {
      _changePage(_currentPageIndex - 1);
    }
  }

  void _changePage(int pageIndex) {
    if (pageIndex != _currentPageIndex &&
        pageIndex >= 0 &&
        pageIndex < widget.pages.length) {
      _currentPageIndex = pageIndex;
      _pageController.animateToPage(
        pageIndex,
        duration: widget.pageDuration,
        curve: widget.pageCurve,
      );

      widget.onPageChanged(pageIndex);
      _resetTimer();
    }
  }

  void _handlePageChanged(int pageIndex) {
    if (pageIndex != _currentPageIndex &&
        pageIndex >= 0 &&
        pageIndex < widget.pages.length) {
      _currentPageIndex = pageIndex;
      widget.onPageChanged(pageIndex);
      _resetTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final progressIndicator = _buildProgressIndicator();
    final pageContent = _buildPageContent();

    if (widget.progressIndicatorPosition == ProgressIndicatorPosition.top) {
      return Column(
        children: [
          if (widget.showProgressIndicator) progressIndicator,
          Expanded(child: pageContent),
        ],
      );
    } else {
      return Column(
        children: [
          Expanded(child: pageContent),
          if (widget.showProgressIndicator) progressIndicator,
        ],
      );
    }
  }

  Widget _buildProgressIndicator() {
    final fill = widget.type?.color(context) ?? context.surfaceColors.dark;

    return Padding(
      padding: widget.indicatorPadding,
      child: Row(
        children: List.generate(widget.pages.length, (index) {
          final isCurrentPage = index == _currentPageIndex;
          final isCompleted = index < _currentPageIndex;

          return Expanded(
            child: Container(
              height: _indicatorHeight,
              margin: EdgeInsets.only(
                right: index < widget.pages.length - 1 ? 8 : 0,
              ),
              decoration: BoxDecoration(
                color: isCompleted ? fill : context.borderColors.primary,
                borderRadius: BorderRadius.circular(context.radii.xs),
              ),
              child: isCurrentPage
                  ? AnimatedBuilder(
                      animation: _timerAnimation,
                      builder: (context, child) {
                        return FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: _timerAnimation.value,
                          child: Container(
                            decoration: BoxDecoration(
                              color: fill,
                              borderRadius: BorderRadius.circular(
                                context.radii.xs,
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : null,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPageContent() {
    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          onPageChanged: _handlePageChanged,
          physics: widget.swipeable
              ? null
              : const NeverScrollableScrollPhysics(),
          itemCount: widget.pages.length,
          itemBuilder: (context, index) {
            final page = widget.pages[index];
            return switch (widget.transition) {
              PagedSegmentTransition.slide => page,
              PagedSegmentTransition.cube => AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) =>
                    _cubeFace(index: index, child: child!),
                child: page,
              ),
            };
          },
        ),
        if (widget.tapToNavigate)
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (_) {
                      _pauseTimer();
                      _isHold = false;
                      _tapTimer?.cancel();
                      _tapTimer = Timer(const Duration(milliseconds: 200), () {
                        _isHold = true;
                      });
                    },
                    onTapUp: (_) {
                      _tapTimer?.cancel();
                      _resumeTimer();
                      if (!_isHold) {
                        _previousPage();
                      }
                    },
                    onTapCancel: () {
                      _tapTimer?.cancel();
                      _resumeTimer();
                    },
                    child: Container(),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (_) {
                      _pauseTimer();
                      _isHold = false;
                      _tapTimer?.cancel();
                      _tapTimer = Timer(const Duration(milliseconds: 200), () {
                        _isHold = true;
                      });
                    },
                    onTapUp: (_) {
                      _tapTimer?.cancel();
                      _resumeTimer();
                      if (!_isHold) {
                        _nextPage();
                      }
                    },
                    onTapCancel: () {
                      _tapTimer?.cancel();
                      _resumeTimer();
                    },
                    child: Container(),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  /// [child] as the face of a cube turning with the pages: the leaving page
  /// hinges on its right edge, the coming one on its left, and both darken
  /// a little as they turn away.
  Widget _cubeFace({required int index, required Widget child}) {
    // `page` is there even while the position is being rebuilt (when its
    // dimensions are not yet known); the page that opens is a fallback only
    // before the first layout.
    final position =
        (_pageController.hasClients ? _pageController.page : null) ??
        _currentPageIndex.toDouble();
    // 0 on screen, -1 gone to the left, 1 still to come on the right.
    final offset = (index - position).clamp(-1.0, 1.0);
    if (offset.abs() >= 1) return const SizedBox.shrink();

    return Transform(
      alignment: offset > 0 ? Alignment.centerLeft : Alignment.centerRight,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(-offset * math.pi / 2),
      child: Opacity(opacity: 1 - offset.abs() * 0.4, child: child),
    );
  }
}
