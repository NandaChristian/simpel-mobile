import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/tanyaKarir/konsultasi1_page.dart';
import 'package:simpel/pages/tanyaKarir/tanya_karir_page.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/info_detail.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class DetailKarirPage extends StatelessWidget {
  final KarirData data;

  const DetailKarirPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Detail Konsultan',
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
                    cardLayout: CardImageLayout.profileCard,
                    title: data.nama,
                    subtitle: '',
                    text1: data.textTopR,
                    text2: data.textBottomL,
                    text3: data.textBottomR,
                    keteranganInfoList: [
                      InfoItemDetail(
                        icon: Icons.calendar_month_outlined,
                        keterangan: data.jadwal,
                      ),
                      InfoItemDetail(
                        icon: Icons.pin_drop_outlined,
                        keterangan: data.keterangan
                      ),
                      InfoItemDetail(
                        icon: Icons.money,
                        keterangan: data.harga,
                      ),
                    ],
                    imagePath: data.imagePath,
                    poinDetailList: [
                      PoinDetail(
                        titleInfo: 'Keahlian',
                        bulletPoints: data.keahlian
                      ),
                      PoinDetail(
                        titleInfo: 'Sertifikasi',
                        bulletPoints: data.sertifikasi
                      ),
                      PoinDetail(
                        titleInfo: 'Layanan yang Ditawarkan',
                        subtitleInfo: data.deskripsi
                      ),
                    ],
                  ),

                  Text(
                    data.harga,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  AppButton(
                    text: 'Mulai Konsultasi',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Konsultasi1Page(),
                        ),
                      );
                    },
                    height: 40,
                    mode: AppButtonMode.fullWidthNoIcon,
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
