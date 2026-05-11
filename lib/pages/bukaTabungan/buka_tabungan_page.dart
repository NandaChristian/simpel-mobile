import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/detail_tabungan.dart';
import 'package:simpel/widgets/kotak_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';

import '../../widgets/navbar_dash.dart';

class BukaTabunganPage extends StatelessWidget {
  const BukaTabunganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Buka Tabungan',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/uang-bank.png'),
          const SizedBox(height: 40),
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
                  // Header
                  Center(
                    child: Text(
                      'Pilihan Tabungan',
                      style: AppTextStyle.subtitle,
                    ),
                  ),
                  const SizedBox(height: 24),

                  KotakCard(
                    title: 'Tabungan Harian',
                    subtitle:
                        'Cocok untuk keperluan sehari-hari (uang saku, jajan, transportasi).',
                    deskripsiList: [
                      'Dapat melakukan top-up & tarik dana.',
                      'Terhubung ke QR / e-wallet.',
                    ],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DetailTabungan(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  KotakCard(
                    title: 'Tabungan Pendidikan',
                    subtitle:
                        'Fokus untuk biaya sekolah, buku, atau semester kuliah.',
                    deskripsiList: [
                      'Disertai tips finansial untuk pelajar.',
                    ],
                    
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DetailTabungan(),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 16),

                KotakCard(
                    title: 
                    'Tabungan Tujuan (Goal Saving)',
                    subtitle:
                    'Menabung berdasarkan target tertentu.',
                    deskripsiList: [
                      'Atur target nominal & tanggal.',
                      'Progress bar.',
                      'Reminder otomatis.',
                    ],
                    onTap: () {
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
          ),
        ],
      ),
    );
  }
}
