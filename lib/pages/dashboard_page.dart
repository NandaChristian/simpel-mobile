import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/asistenKeuangan/asisten_keuangan_page.dart';
import 'package:simpel/pages/bimbinganBelajar/bimbel_page.dart';
import 'package:simpel/pages/bukaTabungan/buka_tabungan_page.dart';
import 'package:simpel/pages/cvDigital/cv_digital_page.dart';
import 'package:simpel/pages/ideBisnis/ide_bisnis_page.dart';
import 'package:simpel/pages/investasiEmas/investasi_emas_page.dart';
import 'package:simpel/pages/kartuTabungan/kartu_tabungan_page.dart';
import 'package:simpel/pages/kontak_darurat_page.dart';
import 'package:simpel/pages/kurs_uang_page.dart';
import 'package:simpel/pages/layananKesehatan/layanan_kesehatan_page.dart';
import 'package:simpel/pages/lowonganKerja/loker_page.dart';
import 'package:simpel/pages/profil/profil_page.dart';
import 'package:simpel/pages/tanyaKarir/tanya_karir_page.dart';
import 'package:simpel/pages/universitas/universitas_page.dart';

import '../widgets/navbar_dash.dart';
import '../widgets/card_menu.dart';
import '../widgets/saldo_card.dart';
import '../widgets/Carousel/info_carousel.dart';
import '../widgets/app_button.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(title: 'Simpel', showBack: false),

      body: Column(
        children: [
          const SizedBox(height: 10),
          // ===== SALDO =====
          SaldoCard(
            rekening: '789996721', 
            saldo: 'Rp 1.500.000',
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const KartuTabunganPage())
              );
            },
          ),
          const SizedBox(height: 20),

          // ===== LAYANAN =====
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Layanan Kami', style: AppTextStyle.title18),
                  
                  const SizedBox(height: 18),
                
                Expanded(
                child: ListView(
                  children: [
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 4,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      children: [
                        CardMenu(
                          imagePath: 'assets/images/cv.png',
                          title: 'Loker',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const LokerPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/wisuda.png',
                          title: 'Universitas',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const UniversitasPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/mencari.png',
                          title: 'Tanya Karir',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const TanyaKarirPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/document-online.png',
                          title: 'CV Digital',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const CvDigitalPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/sains.png',
                          title: 'Bimbel',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const BimbelPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/kesehatan.png',
                          title: 'Layanan Kesehatan',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const LayananKesehatanPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/customer-service.png',
                          title: 'Kontak Darurat',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const KontakDaruratPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/orang.png',
                          title: 'Profil',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const ProfilPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/jabat-tangan.png',
                          title: 'Asisten Keuangan',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const AsistenKeuanganPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/investasi.png',
                          title: 'Investasi Emas',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const InvestasiEmasPage(),
                              ),
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/uang-bank.png',
                          title: 'Buka Tabungan',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const BukaTabunganPage(),
                              ),
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                
                        CardMenu(
                          imagePath: 'assets/images/pertanyaan.png',
                          title: 'Ide Bisnis',
                          onTap: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (_) => const IdeBisnisPage())
                            );
                          },
                          showBorder: false,
                          borderColor: AppColors.lightGrey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    const InfoCarousel(),
                    const SizedBox(height: 30, width: 300),
                    // ===== BUTTON KURS =====
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: AppButton(
                        text: 'Lihat KURS Mata Uang',
                        mode: AppButtonMode.fullWidthWithIcon,
                        height: 40,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const KursUangPage(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              ]
            ),
            ),
          ),
        ],
      ),
    );
  }
}
