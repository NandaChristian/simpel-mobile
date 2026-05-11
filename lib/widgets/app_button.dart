import 'package:flutter/material.dart';
import '../core/theme/colors.dart';
import '../core/theme/text_style.dart';

enum AppButtonMode {
  fullWidthWithIcon, // text kiri, icon kanan (space between)
  fullWidthNoIcon, // text center saja
  compactWithIcon, // text + icon berdampingan di tengah
}

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double height;
  final double radius;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final double? fontSize;
  final FontWeight? fontWeight;
  final AppButtonMode mode;
  final Gradient? gradient;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    required this.height,
    this.radius = 24,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.fontSize = 14,
    this.fontWeight,
    this.mode = AppButtonMode.fullWidthWithIcon,
    this.gradient,
  });

  Widget _buildChild() {
    final textWidget = Text(
      text,
      style: AppTextStyle.subtitleCardTab.copyWith(
        color: textColor ?? Colors.white,
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.w600,
        height: 1,
      ),
      textAlign: TextAlign.center,
    );

    final iconWidget = Icon(
      icon ?? Icons.arrow_forward,
      color: textColor ?? Colors.white,
      size: 20,
    );

    switch (mode) {
      // text kiri | icon kanan
      case AppButtonMode.fullWidthWithIcon:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [textWidget, iconWidget],
        );

      // text center saja
      case AppButtonMode.fullWidthNoIcon:
        return Center(child: textWidget);

      // text + icon berdampingan di tengah
      case AppButtonMode.compactWithIcon:
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [textWidget, const SizedBox(width: 8), iconWidget],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFullWidth = mode != AppButtonMode.compactWithIcon;
    final borderRadius = BorderRadius.circular(radius);

    if (gradient == null) {
      return SizedBox(
        width: isFullWidth ? double.infinity : null,
        height: height,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
          ),
          child: _buildChild(),
        ),
      );
    }
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: borderRadius,
          ),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: _buildChild(),
          ),
        ),
      ),
    );
  }
}
