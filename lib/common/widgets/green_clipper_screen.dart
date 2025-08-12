import 'package:flutter/material.dart';

class GreenBackground extends StatelessWidget {
  const GreenBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Base background
        ClipPath(
          clipper: _BaseClipper(),
          child: Container(
            height: size.height,
            width: size.width,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),

        // First overlay
        ClipPath(
          clipper: _FirstOverlayClipper(),
          child: Container(
            height: size.height,
            width: size.width,
            color: const Color(0xFF4CAF50).withOpacity(0.3),
          ),
        ),

        // Second overlay
        ClipPath(
          clipper: _SecondOverlayClipper(),
          child: Container(
            height: size.height,
            width: size.width,
            color: const Color(0xFF81C784).withOpacity(0.25),
          ),
        ),

        // Third overlay
        ClipPath(
          clipper: _ThirdOverlayClipper(),
          child: Container(
            height: size.height,
            width: size.width,
            color: const Color(0xFFA5D6A7).withOpacity(0.2),
          ),
        ),
      ],
    );
  }
}

class _BaseClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..lineTo(0, size.height)
    ..lineTo(size.width, size.height)
    ..lineTo(size.width, 0)
    ..close();

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _FirstOverlayClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(0, 0)
    ..lineTo(size.width * 0.65, size.height)
    ..lineTo(size.width, size.height)
    ..lineTo(size.width, size.height * 0.3)
    ..close();

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _SecondOverlayClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(0, 0)
    ..lineTo(size.width * 0.45, size.height)
    ..lineTo(0, size.height)
    ..close();

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _ThirdOverlayClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(size.width * 0.3, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width, size.height * 0.6)
    ..close();

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
