import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class ListHeal extends StatelessWidget {
  final String title;
  final String subtitle;
  final String textRight;
  final IconData icon;
  final Color iconBackgroundColor;
  final Color subtitleColor;

  final bool showSubtitle;

  final double? progress; // nilai antara 0.0 - 1.0

  const ListHeal({
    super.key,
    required this.title,
    required this.subtitle,
    required this.textRight,
    required this.icon,
    required this.iconBackgroundColor,
    required this.subtitleColor,
    this.showSubtitle = true,
    this.progress,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Icon
                  Container(
                    width: 32,
                    height: 32,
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: AppTextStyle.textInfo,
                        ),
                        if (showSubtitle) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: subtitleColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Right text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        textRight,
                        style: AppTextStyle.subCV,
                      ),
                    ],
                  ),
                ],
              ),

              // Progress Bar (hanya tampil jika progress tidak null)
              if (progress != null) ...[
                const SizedBox(height: 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: LinearProgressIndicator(
                    value: progress!.clamp(0.0, 1.0),
                    minHeight: 5,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),

        // Divider antar item
        Divider(
          height: 1,
          thickness: 1,
          color: Colors.grey.shade100,
        ),
      ],
    );
  }
}