import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/text_style.dart';

class CardCarousel extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const CardCarousel({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [

          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: AppTextStyle.titleKeterangan,
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: AppTextStyle.subtitleKeterangan,
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // IMAGE
          Image.asset(
            imagePath,
            width: 70,
            height: 70,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
