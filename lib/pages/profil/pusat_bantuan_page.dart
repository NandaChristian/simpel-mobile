import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/profil/jawaban_bantuan_page.dart';
import 'package:simpel/widgets/list_square.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class PusatBantuanPage extends StatelessWidget {
  const PusatBantuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Pusat Bantuan',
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
                    showTitle: false,
                    subtitle: 'Bagaimana cara menarik saldo tabungan SIMPEL?',
                    showKet: false,
                    subtitleColor: AppColors.white,
                    backgroundColor: AppColors.purple,
                    icon: Icons.sim_card_alert_outlined,
                    borderColor: AppColors.purple,
                    iconBackgroundColor: AppColors.primary,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const JawabanBantuanPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  ListSquare(
                    showTitle: false,
                    subtitle: 'Apakah suku bunga tabungan SIMPEL setiap tahun?',
                    showKet: false,
                    subtitleColor: AppColors.white,
                    backgroundColor: AppColors.purple,
                    icon: Icons.sim_card_alert_outlined,
                    borderColor: AppColors.purple,
                    iconBackgroundColor: AppColors.primary,
                  ),
                  const SizedBox(height: 20),
                  ListSquare(
                    showTitle: false,
                    subtitle:
                        'Apakah lowongan kerja di SIMPEL update setiap hari?',
                    showKet: false,
                    subtitleColor: AppColors.white,
                    backgroundColor: AppColors.purple,
                    icon: Icons.sim_card_alert_outlined,
                    borderColor: AppColors.purple,
                    iconBackgroundColor: AppColors.primary,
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
