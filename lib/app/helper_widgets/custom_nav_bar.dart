import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';

import 'hex_color.dart';

class CustomNavBarItem extends StatelessWidget {
  final String svg;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomNavBarItem({
    super.key,
    required this.svg,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8.5.h,
      padding: EdgeInsets.only(top: 1.4.h),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              svg.toString(),
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.40),
              height: 3.h,
            ),
            // SizedBox(height: 0.4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 8.sp,
                color:
                    isSelected ? Colors.white : Colors.white.withOpacity(0.40),
              ),
            ),

            // SizedBox(height: 0.3.h) ,
            isSelected
                ? ClipPath(
                    clipper: CurvedTriangleClipper(),
                    child: Container(
                      height: 1.5.h,
                      width: 6.w,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                    ),
                  )
                : SizedBox(
                    height: 1.5.h,
                  ),
          ],
        ),
      ),
    );
  }
}

class CurvedTriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height); // start at the bottom-left corner

    // Curve to the top-middle with a circular curve
    path.quadraticBezierTo(
        size.width / 2, -size.height * 0.3, size.width, size.height);

    // Line to the bottom-right corner
    path.lineTo(size.width, size.height);

    path.close(); // close the path to form a triangular shape
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}

class MyCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double radius = size.width / 2;
    double gapWidth = 24.0; // Adjust the gap width as needed

    Paint paint = Paint()
      ..color = HexColor("00BDCD").withOpacity(0.2)
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2), radius: radius),
      0.2,
      2 * 3.1415926535897932 -
          _degreesToRadians(gapWidth), // Draw a circle with a gap
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }

  double _degreesToRadians(double degrees) {
    return degrees * (0.1415926535897932 / 180.0);
  }
}
