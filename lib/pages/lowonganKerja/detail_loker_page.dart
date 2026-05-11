import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/lowonganKerja/loker_page.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class DetailLokerPage extends StatelessWidget {
  final LokerData data;

  const DetailLokerPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Lowongan Kerja',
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
                      InfoItemDetail(
                        icon: Icons.pin_drop_outlined,
                        keterangan: data.alamat
                      ),
                      InfoItemDetail(
                        icon: Icons.money,
                        keterangan: data.gaji,
                      ),
                      InfoItemDetail(
                        icon: Icons.calendar_today_outlined,
                        keterangan: data.tanggal,
                      ),
                      InfoItemDetail(
                        icon: Icons.mail_outline_outlined,
                        keterangan: data.email,
                      ),
                      InfoItemDetail(
                        icon: Icons.call,
                        keterangan: data.noTelp,
                        showCopyIcon: true,
                      ),
                      InfoItemDetail(icon: Icons.info_outline_rounded, keterangan: data.kategori),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [
                      PoinDetail(
                        titleInfo: 'Deskripsi Pekerjaan',
                        subtitleInfo: data.deskripsiKerja,
                      ),
                      PoinDetail(
                        titleInfo: 'Deskripsi Tugas Kerja',
                        subtitleInfo: data.deskripsiJob,
                      ),
                      PoinDetail(
                        titleInfo: 'Keahlian yang dibutuhkan',
                        bulletPoints: data.keahlian,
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
