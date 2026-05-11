import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bimbinganBelajar/bimbel_page.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class DetailBimbelPage extends StatelessWidget {
  final BimbelData data;

  const DetailBimbelPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Bimbingan Belajar',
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
                    data.judul,
                    style: AppTextStyle.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  InfoDetail(
                    cardLayout: CardImageLayout.titleWithSub,
                    title: data.judul,
                    subtitle: data.nama,
                    keteranganInfoList: [
                      InfoItemDetail(icon: Icons.calendar_today_outlined, keterangan: data.jadwal),
                      InfoItemDetail(icon: Icons.watch_outlined, keterangan: data.waktu),
                      InfoItemDetail(icon: Icons.pin_drop_outlined, keterangan: data.ket),
                      InfoItemDetail(icon: Icons.money, keterangan: data.harga),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [
                      PoinDetail(
                        titleInfo: 'Tentang Kelas',
                        subtitleInfo: data.deskripsi,
                      ),
                      PoinDetail(
                        titleInfo: 'Cocok Untuk',
                        bulletPoints: data.rekomen
                      ),
                      PoinDetail(appButton: ['Daftar Bimbingan Belajar']),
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
