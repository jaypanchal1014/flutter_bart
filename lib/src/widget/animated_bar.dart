import 'package:flutter/material.dart';

class AnimatedBar extends StatelessWidget {
  final double height;

  final double width;

  final Color color;

  final Gradient? gradient;

  final BorderRadius borderRadius;

  final Duration duration;

  final Curve curve;

  const AnimatedBar({
    super.key,
    required this.height,
    required this.color,
    this.width = 30,
    this.gradient,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.duration = const Duration(milliseconds: 800),
    this.curve = Curves.easeOutBack,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,

      curve: curve,

      width: width,

      height: height,

      decoration: BoxDecoration(
        color: gradient == null ? color : null,

        gradient: gradient,

        borderRadius: borderRadius,
      ),
    );
  }
}
