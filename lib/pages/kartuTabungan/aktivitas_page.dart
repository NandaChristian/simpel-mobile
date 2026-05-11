import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/list_round.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class AktivitasPage extends StatelessWidget {
  const AktivitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Aktivitas',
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
                  Column(
                    children: [
                      Text(
                        'Ringkasan Aktivitas Anda',
                        style: AppTextStyle.subtitle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),
                      ListRound(
                        title: 'Uang Masuk',
                        subtitle: 'Transfer dari PT ABC',
                        textRight: 'Rp50.000,-',
                        icon: Icons.arrow_downward,
                        borderColor: AppColors.success,
                        iconBackgroundColor: AppColors.success,
                        textRightColor: AppColors.success,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
                      ),
                      const SizedBox(height: 20),
                  
                      ListRound(
                        title: 'Uang Keluar',
                        subtitle: 'Pembayaran Tagihan',
                        textRight: 'Rp10.000,-',
                        icon: Icons.arrow_upward,
                        borderColor: AppColors.danger,
                        iconBackgroundColor: AppColors.danger,
                        textRightColor: AppColors.danger,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Saldo Akhir',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkGray,
                        ),
                      ),

                  Text(
                    'Rp1.500.000,-',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                    ],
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
