import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import '../core/theme/text_style.dart';

class CardMenu extends StatelessWidget {
  final String? imagePath;
  final IconData? icon;
  final String title;
  final VoidCallback? onTap;
  final bool showBorder;
  final bool showIcon;
  final TextStyle? titleStyle;
  final Color borderColor;
  final Color? backgroundColor;
  final Color? iconColor;

  const CardMenu({
    super.key,
    this.imagePath,
    this.icon,
    required this.title,
    this.titleStyle,
    this.onTap,
    this.showBorder = false,
    this.showIcon = true,
    required this.borderColor,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minWidth: 110),
        padding: showBorder ? const EdgeInsets.all(10) : EdgeInsets.zero,
        decoration: showBorder
            ? BoxDecoration(
                color: backgroundColor,
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (showIcon) ...[
                if (icon != null)
                  Icon(icon, size: 20, color: iconColor ?? AppColors.darkGray)
                else if (imagePath != null)
                  Image.asset(
                    imagePath!,
                    width: 50,
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                const SizedBox(height: 2),
              ],
              Text(
                title,
                style: titleStyle ?? AppTextStyle.keteranganMenu,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
