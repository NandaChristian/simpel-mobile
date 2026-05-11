import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class LokasiBankPage extends StatelessWidget {
  const LokasiBankPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Lokasi Bank',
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
                  InfoCard(title: 'PT. BPR BANK XXXX', subtitle: '', keteranganInfoList: [
                    InfoItem(icon: Icons.pin_drop_outlined, keterangan: '34JQ+5V2, Jl. Projosumarto II, Badiran, Pesayangan, Kec. Talang, Kabupaten Tegal, Jawa Tengah 52193'),
                    InfoItem(icon: Icons.import_contacts, keterangan: '08996060666'),
                  ], imagePath: 'assets/images/lokasi-bank.png'), 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
