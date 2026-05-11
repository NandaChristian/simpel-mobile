import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/verif_wajah3_page.dart';
import 'package:simpel/widgets/verif.dart';

import '../../widgets/navbar_dash.dart';

class VerifWajah2Page extends StatelessWidget {
  const VerifWajah2Page({super.key});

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
                imagePath: 'assets/images/foto.png',
                width: 345,
                height: 504,
                subtitle: 'Posisikan wajah di dalam bingkai',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VerifWajah3Page()),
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
