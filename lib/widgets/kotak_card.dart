import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/detail_tabungan.dart';
import 'package:simpel/widgets/app_button.dart';
import '../widgets/bullet_text.dart';

class KotakCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> deskripsiList;
  final VoidCallback? onTap;
  final Color? textColor; 
  final Color? bulletColor;


  const KotakCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.deskripsiList,
    required this.onTap,
    this.textColor,
    this.bulletColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345,
      height: 219,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset('assets/images/card.png', fit: BoxFit.cover),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [Text(title, style: AppTextStyle.titleCardTab)],
                    ),
                    const SizedBox(height: 8),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(subtitle, style: AppTextStyle.subtitleCardTab),
                        const SizedBox(height: 4),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: deskripsiList.map((text) => BulletText(
                            text: text,
                            textColor: AppColors.white,
                            bulletColor: AppColors.white,
                          )).toList(),
                        ),

                      ],
                    ),
                    const SizedBox(height: 10),
                    AppButton(
                      text: 'Buka Tabungan',
                      mode: AppButtonMode.fullWidthNoIcon,
                      textColor: AppColors.primary,
                      height: 40,
                      backgroundColor: AppColors.white,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailTabungan(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
