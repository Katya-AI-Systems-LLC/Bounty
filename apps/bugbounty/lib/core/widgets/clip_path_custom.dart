import 'package:flutter/material.dart';

/// Кастомный ClipPath
class ClipPathCustom extends StatelessWidget {
  final Widget child;
  final CustomClipper<Path> clipper;
  final Clip clipBehavior;

  const ClipPathCustom({
    super.key,
    required this.child,
    required this.clipper,
    this.clipBehavior = Clip.antiAlias,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: clipper,
      clipBehavior: clipBehavior,
      child: child,
    );
  }
}

/// Clipper для скругленных углов
class RoundedCornerClipper extends CustomClipper<Path> {
  final double radius;

  RoundedCornerClipper({this.radius = 10.0});

  @override
  Path getClip(Size size) {
    final path = Path();
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(radius),
      ),
    );
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return oldClipper != this;
  }
}

