import 'package:cargopas_driver_v1/app/helper_widgets/hex_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DottedLinePainter extends CustomPainter {
  final bool isVertical;

  DottedLinePainter({required this.isVertical});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = HexColor("E2E2E2")
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    const double dashWidth = 5.0;
    const double dashSpace = 5.0;

    double currentPoint = 0.0;

    while (currentPoint < (isVertical ? size.height : size.width)) {
      if (isVertical) {
        canvas.drawLine(
          Offset(0, currentPoint),
          Offset(0, currentPoint + dashWidth),
          paint,
        );
      } else {
        canvas.drawLine(
          Offset(currentPoint, 0),
          Offset(currentPoint + dashWidth, 0),
          paint,
        );
      }

      currentPoint += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
