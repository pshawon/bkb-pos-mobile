import 'package:flutter/material.dart';

class POSCustomCurvedEdges extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);


    final firstCurve = Offset(0, size.height - 40);
    final lastCurve = Offset(40, size.height - 40);
    path.quadraticBezierTo(firstCurve.dx, firstCurve.dy, lastCurve.dx, lastCurve.dy);

    // Second curve
    final secondFirstCurve = Offset(0, size.height - 40);
    final secondLastCurve = Offset(size.width - 40, size.height - 40);
    path.quadraticBezierTo(secondFirstCurve.dx, secondFirstCurve.dy, secondLastCurve.dx, secondLastCurve.dy);

    // Third curve
    final thirdFirstCurve = Offset(size.width, size.height - 40);
    final thirdLastCurve = Offset(size.width, size.height);
    path.quadraticBezierTo(thirdFirstCurve.dx, thirdFirstCurve.dy, thirdLastCurve.dx, thirdLastCurve.dy);

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
