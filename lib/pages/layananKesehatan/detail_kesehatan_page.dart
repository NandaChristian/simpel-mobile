import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import '../layananKesehatan/layanan_kesehatan_page.dart';

class DetailKesehatanPage extends StatelessWidget {
  final LayananKesehatanData data;

  const DetailKesehatanPage({super.key,  required this.data});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Layanan Kesehatan',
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
                        icon: Icons.info_outline,
                        keterangan: data.deskripsi,
                      ),
                      InfoItemDetail(
                        icon: Icons.call,
                        keterangan: data.noTelp,
                        showCopyIcon: true,
                      ),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [
                      PoinDetail(
                        titleInfo: 'Pelayanan',
                        bulletPoints: data.pelayanan,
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
