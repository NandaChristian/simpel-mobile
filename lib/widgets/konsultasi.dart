import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class Konsultasi extends StatelessWidget {
  final String imagePath;
  final String? subtitle;
  final double width;
  final double height;
  final VoidCallback onPressed;
  final bool showSubtitle;

  // Tambahan baru
  final String? callerImagePath; // gambar kecil pojok kanan atas
  final bool showCallerImage;    // tampilkan gambar caller atau tidak
  final bool isCallActive;       // false = (hijau), true = (merah)

  const Konsultasi({
    super.key,
    required this.imagePath,
    required this.subtitle,
    required this.width,
    required this.height,
    required this.onPressed,
    this.showSubtitle = true,
    // Tambahan baru
    this.callerImagePath,
    this.showCallerImage = false,
    this.isCallActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Anatasya Riza', style: AppTextStyle.subtitle),
        const SizedBox(height: 4),

        // Subtitle (timer) — tampil hanya jika showSubtitle true dan subtitle tidak null
        if (showSubtitle && subtitle != null) ...[
          Text(
            subtitle!,
            style: AppTextStyle.keteranganText,
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: 15),

        // Gambar dokter + gambar caller (pojok kanan atas)
        Stack(
          children: [
            Image.asset(
              imagePath,
              width: width,
              height: height,
              fit: BoxFit.contain,
            ),

            // Gambar caller — hanya tampil jika showCallerImage true dan path tersedia
            if (showCallerImage && callerImagePath != null)
              Positioned(
                top: 12,
                right: 12,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    callerImagePath!,
                    width: 105,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),

        // Tombol kontrol
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tombol kamera
            _CircleIconButton(
              icon: Icons.videocam,
              color: AppColors.secondary,
              size: 44,
              iconSize: 24,
              onTap: () {},
            ),
            const SizedBox(width: 28),

            // Tombol telepon 
            _CircleIconButton(
              icon: isCallActive ? Icons.call_end : Icons.phone,
              color: isCallActive
                  ? AppColors.danger
                  : AppColors.success,
              size: 52,
              iconSize: 32,
              onTap: onPressed,
            ),
            const SizedBox(width: 28),

            // Tombol mikrofon
            _CircleIconButton(
              icon: Icons.mic,
              color: AppColors.secondary,
              size: 44,
              iconSize: 24,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final double size;
  final double iconSize;

  const _CircleIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.size = 50,
    this.iconSize = 22,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: iconSize),
      ),
    );
  }
}