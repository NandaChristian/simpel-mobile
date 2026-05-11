import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';

class KotakWarna extends StatelessWidget {
  final Color background;
  final bool showBorder;
  final Color? borderColor;

  const KotakWarna({
    super.key,
    required this.background,
    this.showBorder = false,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(
          color: showBorder ? (borderColor ?? AppColors.black) : Colors.transparent,
          width: showBorder ? 3 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
