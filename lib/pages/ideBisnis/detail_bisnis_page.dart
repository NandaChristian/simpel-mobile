import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/ideBisnis/ide_bisnis_page.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class DetailBisnisPage extends StatelessWidget {
  final IdeBisnisData data;

  const DetailBisnisPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Ide Bisnis',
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
                  Text(
                    data.nama,
                    style: AppTextStyle.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  InfoDetail(
                    cardLayout: CardImageLayout.titleOnly,
                    title: data.nama,
                    keteranganInfoList: [
                      InfoItemDetail(
                        icon: Icons.info_outline,
                        keterangan: data.deskripsi,
                      ),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [],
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
