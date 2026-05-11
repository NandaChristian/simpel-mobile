// widgets/swap_button.dart
import 'package:flutter/material.dart';

class SwapButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final double size;

  const SwapButton({
    super.key,
    required this.onPressed,
    this.backgroundColor = Colors.green,
    this.iconColor = Colors.white,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.swap_vert,
            color: iconColor,
            size: size * 0.58,
          ),
        ),
      ),
    );
  }
}