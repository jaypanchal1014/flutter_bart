import 'package:flutter/widgets.dart';

class AnimatedBar extends StatelessWidget {
  final double height;
  final Color color;
  const AnimatedBar({super.key, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      width: 25,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
