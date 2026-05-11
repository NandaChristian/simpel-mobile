import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/asistenKeuangan/tambah_target_page.dart';
import 'package:simpel/pages/asistenKeuangan/tambah_transaksi_page.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/card_rekening.dart';
import 'package:simpel/widgets/list_heal.dart';
import 'package:simpel/widgets/list_riwayat.dart';
import 'package:simpel/widgets/list_round.dart';
import 'package:simpel/widgets/logo_halaman.dart';

import '../../widgets/navbar_dash.dart';

class AsistenKeuanganPage extends StatelessWidget {
  const AsistenKeuanganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Asisten Keuangan',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/jabat-tangan.png'),
          const SizedBox(height: 40),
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
                  CardRekening(
                    title: 'Saldo',
                    noRek: 'Rp1.500.000',
                    nama: 'Bulan ini',
                  ),
                  const SizedBox(height: 15),
                  ListRound(
                    title: 'Pemasukan',
                    subtitle: '+10% dari bulan lalu',
                    textRight: 'Rp500.000,-',
                    icon: Icons.trending_up,
                    borderColor: AppColors.success,
                    iconBackgroundColor: AppColors.success,
                    textRightColor: AppColors.darkGray,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.success,
                  ),
                  const SizedBox(height: 15),
                  ListRound(
                    title: 'Pengeluaran',
                    subtitle: '4% dari bulan lalu',
                    textRight: 'Rp150.000,-',
                    icon: Icons.trending_down,
                    borderColor: AppColors.danger,
                    iconBackgroundColor: AppColors.danger,
                    textRightColor: AppColors.darkGray,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.danger,
                  ),
                  const SizedBox(height: 15),
                  AppButton(
                    text: 'Transaksi',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TambahTransaksiPage(),
                        ),
                      );
                    },
                    height: 40,
                    mode: AppButtonMode.compactWithIcon,
                    icon: Icons.add,
                    backgroundColor: AppColors.primary,
                  ),
                  const SizedBox(height: 15),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Target Tabungan', style: AppTextStyle.title18),
                          const SizedBox(height: 10),
                          AppButton(
                            text: 'Tambah',
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const TambahTargetPage(),
                                ),
                              );
                            },
                            height: 40,
                            mode: AppButtonMode.compactWithIcon,
                            icon: Icons.add,
                            backgroundColor: AppColors.purple,
                          ),
                        ],
                      ),
                      ListHeal(
                        title: 'Laptop Baru',
                        subtitle: 'Rp3.500.000 / Rp8.000.000',
                        textRight: '44%/100%',
                        icon: Icons.laptop_mac_outlined,
                        iconBackgroundColor: AppColors.primary,
                        subtitleColor: AppColors.primary,
                        progress: 0.44,
                      ),
                      const SizedBox(height: 10),
                      ListHeal(
                        title: 'Rumah',
                        subtitle: 'Rp100.000 / Rp1.000.000.000',
                        textRight: '1%/100%',
                        icon: Icons.home_outlined,
                        iconBackgroundColor: AppColors.purple,
                        subtitleColor: AppColors.primary,
                        progress: 0.1,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Pengeluaran per Kategori',
                        style: AppTextStyle.title18,
                      ),
                      const SizedBox(height: 10),
                      ListHeal(
                        title: 'Makanan',
                        subtitle: '',
                        showSubtitle: false,
                        textRight: 'Rp200.000',
                        icon: Icons.food_bank_outlined,
                        iconBackgroundColor: AppColors.success,
                        subtitleColor: AppColors.primary,
                        progress: 0.44,
                      ),
                      ListHeal(
                        title: 'Transportasi',
                        subtitle: '',
                        showSubtitle: false,
                        textRight: 'Rp50.000',
                        icon: Icons.car_crash_outlined,
                        iconBackgroundColor: AppColors.danger,
                        subtitleColor: AppColors.primary,
                        progress: 0.10,
                      ),
                      ListHeal(
                        title: 'Pendidikan',
                        subtitle: '',
                        showSubtitle: false,
                        textRight: 'Rp500.000',
                        icon: Icons.school_outlined,
                        iconBackgroundColor: AppColors.primary,
                        subtitleColor: AppColors.primary,
                        progress: 0.75,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Transaksi Terakhir',
                            style: AppTextStyle.title18,
                          ),
                          AppButton(
                            text: 'Lihat Semua',
                            onPressed: () {},
                            height: 40,
                            mode: AppButtonMode.compactWithIcon,
                            icon: Icons.arrow_upward_outlined,
                            backgroundColor: AppColors.purple,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ListRiwayat(
                        title: 'Uang Saku',
                        subtitle: '13 November',
                        textRight: '+Rp10.000',
                        subRight: '',
                        icon: Icons.wallet_outlined,
                        iconBackgroundColor: AppColors.success,
                        textRightColor: AppColors.success,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
                      ),

                      ListRiwayat(
                        title: 'Kopi & Snack',
                        subtitle: '11 November',
                        textRight: '-Rp35.000',
                        subRight: '',
                        icon: Icons.coffee_outlined,
                        iconBackgroundColor: AppColors.danger,
                        textRightColor: AppColors.danger,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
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
