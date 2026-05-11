import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/list_square.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Notifikasi',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),

              child: ListView(
                children: [
                  ListSquare(
                    title: 'Ganti Pin Berkala', 
                    subtitle: 'Demi keamanan akun, harap ganti PIN Anda secara berkala', 
                    ket: '11 Mei 2025 | 10:00', 
                    icon: Icons.info_outline_rounded, 
                    borderColor: AppColors.orange, 
                    iconBackgroundColor: AppColors.orange
                  ),
                  const SizedBox(height: 20),
                  ListSquare(
                    title: 'Fitur Baru Tersedia!', 
                    subtitle: 'Kini kamu bisa menambahkan kontak darurat di aplikasi', 
                    ket: '10 Mei 2025 | 15:30', 
                    icon: Icons.info_outline_rounded, 
                    borderColor: AppColors.orange, 
                    iconBackgroundColor: AppColors.orange
                  ),
                  const SizedBox(height: 20),
                  ListSquare(
                    title: 'Pembaruan Kebijakan', 
                    subtitle: 'Syarat & Ketentuan penggunaan aplikasi telah diperbarui', 
                    ket: '08 Mei 2025 | 09:00', 
                    icon: Icons.info_outline_rounded, 
                    borderColor: AppColors.orange, 
                    iconBackgroundColor: AppColors.orange
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
