import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/kartuTabungan/aktivitas_page.dart';
import 'package:simpel/widgets/info_kartuTab.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class KartuTabunganPage extends StatelessWidget {
  const KartuTabunganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Kartu Tabungan',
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
                 InfoKartutab(
                  rekening: '7899996721', 
                  saldo: 'Rp1.500.000,-', 
                  nama: 'Afrizal Maulana Sulton', 
                  perusahaan: 'PT. NAMA BPR ANDA',
                  onTap: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (_) => const AktivitasPage())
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