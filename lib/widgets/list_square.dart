import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class ListSquare extends StatelessWidget {
  final String? title;
  final String subtitle;
  final String? ket;
  final IconData icon;
  final Color borderColor;
  final Color iconBackgroundColor;
  final bool showTitle;
  final bool showKet;

  final Color? backgroundColor;
  final Color? subtitleColor;

  final VoidCallback? onTap;
  

  const ListSquare({
    super.key,
    this.title,
    required this.subtitle,
    this.ket,
    required this.icon,
    required this.borderColor,
    required this.iconBackgroundColor,
    this.showTitle = true,
    this.showKet = true,

    this.backgroundColor,
    this.subtitleColor,

    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor?? AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (showTitle && title != null) ... [
                      Text(
                        title!,
                        style: AppTextStyle.text,
                      ),
                      ],
                      const SizedBox(height: 5),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: subtitleColor ?? AppColors.darkGray,
                        ),
                      ),
                      const SizedBox(height: 5),
                      if (showTitle && title != null) ...[
                      Text(
                        ket!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey,
                        ),
                      ),
                      ]
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
