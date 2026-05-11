import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/universitas/universitas_page.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class DetailUnivPage extends StatelessWidget {
  final UniversitasData data;

  const DetailUnivPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Universitas',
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
                    cardLayout: CardImageLayout.titleWithSub,
                    title: data.nama,
                    subtitle: data.lokasi,
                    keteranganInfoList: [
                      InfoItemDetail(
                        icon: Icons.pin,
                        keterangan: data.akreditasText,
                      ),
                      InfoItemDetail(
                        icon: Icons.pin,
                        keterangan: data.noTelp,
                        showCopyIcon: true,
                      ),
                      InfoItemDetail(
                        icon: Icons.pin,
                        keterangan: data.urutan,
                      ),
                      InfoItemDetail(
                        icon: Icons.pin, 
                        keterangan: data.web
                      ),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [
                      PoinDetail(
                        titleInfo: 'Program Studi',
                        bulletPoints: data.prodi
                      ),
                      PoinDetail(appButton: ['Peta Lokasi']),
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
