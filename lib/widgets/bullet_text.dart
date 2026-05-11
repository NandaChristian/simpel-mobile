import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class BulletText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Color? bulletColor;
  final TextStyle? textStyle;

  const BulletText({
    super.key,
    required this.text,
    this.textColor,
    this.bulletColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bullet custom
          Container(
            width: 5,
            height: 5,
            margin: const EdgeInsets.only(top: 6, right: 8),
            decoration: BoxDecoration(
              color: bulletColor ?? AppColors.grey,
              shape: BoxShape.circle,
            ),
          ),

          // Text
          Expanded(
            child: Text(
              text,
              style: (textStyle ?? AppTextStyle.keteranganText).copyWith(
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}