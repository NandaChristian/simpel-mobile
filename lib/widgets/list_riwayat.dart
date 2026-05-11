import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class ListRiwayat extends StatelessWidget {
  final String title;
  final String subtitle;
  final String textRight;
  final String? subRight;
  final IconData icon;
  final Color iconBackgroundColor;
  final Color textRightColor;
  final Color subtitleColor;
  final TextStyle? textStyle;


  const ListRiwayat({
    super.key,
    required this.title,
    required this.subtitle,
    required this.textRight,
    required this.subRight,
    required this.icon,
    required this.iconBackgroundColor,
    required this.textRightColor,
    required this.subtitleColor,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.white,
          ),
          child: Row(
            children: [
              // Icon Saldo
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: AppColors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),

              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.titleList,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: (
                        textStyle ?? AppTextStyle.keteranganText).copyWith(
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  Text(
                    textRight,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: textRightColor,
                    ),
                  ),

                  if (subRight != null) ...[
                  const SizedBox(height: 2),
                    Text(
                      subRight!,
                      style: AppTextStyle.keteranganText,
                    ),
                  ]
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
