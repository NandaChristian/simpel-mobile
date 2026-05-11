import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/verif_wajah1_page.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/bullet_text.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import 'package:simpel/widgets/tabel_tabungan.dart';

class DetailTabungan extends StatefulWidget {
  const DetailTabungan({super.key});


  @override
  State<DetailTabungan> createState() => _DetailTabunganState();
}

class _DetailTabunganState extends State<DetailTabungan> {
  final List<InfoTabungan> informasiList = [
    InfoTabungan(
      text: 'Biaya Admin Bulanan*',
      angka: 'Rp5.000,-'
    ),
    InfoTabungan(
      text: 'Setoran Awal',
      angka: 'Rp50.000,-'
    ),
    InfoTabungan(
      text: 'Saldo Minimum',
      angka: 'Rp10.000,-'
    ),
    InfoTabungan(
      text: 'Bunga Tabungan',
      angka: 's/d 0.2% per tahun'
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Tabungan Harian',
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
                  // Header
                  Center(
                    child: Text(
                      'Tabungan Harian',
                      style: AppTextStyle.subtitle,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text('Cocok untuk keperluan sehari-hari (uang saku, jajan, transportasi).',
                  style: AppTextStyle.text,
                  ),
                  const SizedBox(height: 10),

                  const BulletText(text: 'Dapat melakukan top-up & tarik dana.'),
                  const BulletText(text: 'Terhubung ke QR / e-wallet.'),

                  const SizedBox(height: 20),

                  TabelTabungan(
                    informasi: informasiList,
                    header: 'Informasi Tabungan',
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'Dengan melanjutkan, saya menyetujui segala Syarat & Ketentuan yang ada.',
                    style: AppTextStyle.keteranganText2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'Masukkan Setoran Awal',
                    style: AppTextStyle.labelForm2,
                  ),
                  InputCustom(label: '', name: 'm'),

                  AppButton(
                    text: 'Lanjutkan', 
                    mode: AppButtonMode.fullWidthNoIcon,
                    height: 40,
                    onPressed: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (_) => const VerifWajah1Page())
                    );
                  })
                ],
                
              ),
            ),
          ),

        ],
      ),
    );
  }
}