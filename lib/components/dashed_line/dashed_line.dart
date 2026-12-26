// Flutter imports:
import 'package:flutter/widgets.dart';

/// A dashed line filling its box along [axis] — a ticket's tear line, a
/// timeline's stretch still to come.
class DashedLine extends StatelessWidget {
  const DashedLine({required this.color, this.axis = Axis.horizontal, super.key});

  final Color color;
  final Axis axis;

  static const _dash = 4.0;
  static const _gap = 3.0;
  static const _thickness = 1.5;

  @override
  Widget build(BuildContext context) {
    final isHorizontal = axis == Axis.horizontal;
    return SizedBox(
      width: isHorizontal ? double.infinity : _thickness,
      height: isHorizontal ? _thickness : double.infinity,
      child: CustomPaint(
        painter: _DashPainter(color: color, axis: axis),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  const _DashPainter({required this.color, required this.axis});

  final Color color;
  final Axis axis;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = DashedLine._thickness
      ..strokeCap = StrokeCap.round;
    final isHorizontal = axis == Axis.horizontal;
    final length = isHorizontal ? size.width : size.height;
    final across = (isHorizontal ? size.height : size.width) / 2;

    for (var start = 0.0; start < length; start += DashedLine._dash + DashedLine._gap) {
      final end = (start + DashedLine._dash).clamp(0.0, length);
      canvas.drawLine(
        isHorizontal ? Offset(start, across) : Offset(across, start),
        isHorizontal ? Offset(end, across) : Offset(across, end),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashPainter oldDelegate) => oldDelegate.color != color || oldDelegate.axis != axis;
}
