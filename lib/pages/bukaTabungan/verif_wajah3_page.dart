import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/pin_verif_page.dart';
import 'package:simpel/widgets/verif.dart';

import '../../widgets/navbar_dash.dart';

class VerifWajah3Page extends StatelessWidget {
  const VerifWajah3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Verifikasi Wajah',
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
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Verif(
                imagePath: 'assets/images/check.png',
                width: 150,
                height: 150,
                subtitle: 'Posisikan wajah di dalam bingkai',
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => const PinVerifPage())
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
