import 'package:flutter/material.dart';

class CircularAvatar extends StatelessWidget {
  final Widget child;
  final double size;

  const CircularAvatar({super.key, required this.child, this.size = 50});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(child: child),
    );
  }
}
