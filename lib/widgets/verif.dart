import 'package:flutter/material.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';

class Verif extends StatelessWidget {
  final String imagePath;
  final String subtitle;
  final double width;
  final double height;
  final VoidCallback onPressed;

  const Verif({
    super.key,
    required this.imagePath,
    required this.subtitle,
    required this.width,
    required this.height,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Verifikasi Wajah', style: AppTextStyle.subtitle),
        const SizedBox(height: 15),
        Text(
          subtitle,
          style: AppTextStyle.keteranganText,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),

        Image.asset(imagePath, width: width, height: height, fit: BoxFit.contain),
        const SizedBox(height: 20),

        AppButton(
          text: 'Ambil Foto',
          mode: AppButtonMode.fullWidthNoIcon,
          height: 40,
          onPressed: onPressed,
        ),
      ],
    );
  }
}
