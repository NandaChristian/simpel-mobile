import 'package:flutter/material.dart';
import 'package:simpel/core/theme/text_style.dart';
class CardRekening extends StatelessWidget {
  final String title;
  final String noRek;
  final String nama;
  final String backgroundImage;


  const CardRekening({
    super.key,
    required this.title,
    required this.noRek,
    required this.nama,
    this.backgroundImage = 'assets/images/card.png',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345,
      height: 133,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(backgroundImage, fit: BoxFit.cover),
            ),
      
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title, 
                      style: AppTextStyle.titleRek
                    ),
                    const SizedBox(height: 8),
                      
                    Text(
                      noRek, 
                      style: AppTextStyle.noRek
                    ),
                    const SizedBox(height: 8),
                          
                    Text(
                      nama,
                      style: AppTextStyle.subtitleKeterangan,
                    ),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
