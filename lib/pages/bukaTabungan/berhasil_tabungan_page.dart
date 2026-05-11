import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/dashboard_page.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/card_rekening.dart';


class BerhasilTabunganPage extends StatelessWidget {
  const BerhasilTabunganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
    
      body: Column(
        children: [
          const SizedBox(height: 90),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 32.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Center(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                      ),
                      child: Text(
                        'Pembukaan Rekening Tabungan Berhasil!',
                        style: AppTextStyle.title18,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      '13 November 2025 | 10:46:23 WIB',
                      style: AppTextStyle.keteranganText,
                    ),
                    const SizedBox(height: 20),

                    CardRekening(
                      title: 'Tabungan Harian', 
                      noRek: '1294 1301 1203 8634', 
                      nama: 'Afrizal Maulana Sulton'
                    ),
                    const SizedBox(height: 20),
                  

                    Text('Setoran awal dengan nominal RP50.000,- telah masuk ke rekening tabungan harian Anda. Rekening sudah dapat digunakan untuk transaksi',
                    style: AppTextStyle.keteranganText,
                    textAlign: TextAlign.left,
                    ),
                    const SizedBox(height: 20),

                    AppButton(
                      text: 'Beranda', 
                      mode: AppButtonMode.fullWidthNoIcon,
                      onPressed: () {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (_) => const DashboardPage())
                        );
                      }, 
                      height: 40,
                    ),
                  ],
                ),
              ),
            
              
            ),
          ),
          
        ],
      ),
    );
  }
}
