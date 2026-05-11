import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/list_round.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class CekMutasiPage extends StatelessWidget {
  const CekMutasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Cek Mutasi',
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

              child: Column(
                children: [
                  Text(
                    'Riwayat Saldo Aktif',
                    style: AppTextStyle.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  ListRound(
                    title: 'Saldo', 
                    subtitle: '12 April 2025', 
                    textRight: 'Rp5.000.000,-', 
                    icon: Icons.code, 
                    borderColor: AppColors.primary, 
                    iconBackgroundColor: AppColors.primary, 
                    textRightColor: AppColors.primary,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.grey,
                  ),
                  const SizedBox(height: 20),

                  ListRound(
                    title: 'Saldo', 
                    subtitle: '10 April 2025', 
                    textRight: 'Rp5.000.000,-', 
                    icon: Icons.code, 
                    borderColor: AppColors.primary, 
                    iconBackgroundColor: AppColors.primary, 
                    textRightColor: AppColors.primary,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.grey,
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
