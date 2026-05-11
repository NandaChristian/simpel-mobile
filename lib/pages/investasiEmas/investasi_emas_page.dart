import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/card_menu.dart';
import 'package:simpel/widgets/card_rekening.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/list_riwayat.dart';
import 'package:simpel/widgets/list_round.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import 'package:simpel/widgets/popup_custom.dart';

import '../../widgets/navbar_dash.dart';

class InvestasiEmasPage extends StatefulWidget {
  const InvestasiEmasPage({super.key});

  @override
  State<InvestasiEmasPage> createState() => _InvestasiEmasPageState();
}

class _InvestasiEmasPageState extends State<InvestasiEmasPage> {
  final TextEditingController _controller = TextEditingController();
  final double hargaPerGram = 1500000;
  double _jumlahUang = 0;
  int? _selectedNominal;

  bool get _isValid => _jumlahUang > 0;
  double get _emasDidapat => _jumlahUang / hargaPerGram;

  void _resetForm() {
    setState(() {
      _jumlahUang = 0;
      _selectedNominal = null;
      _controller.clear();
    });
  }

  String _formatRupiah(int value) {
    return 'Rp${value.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )},-';
  }


  void _setNominal(int nominal) {
    setState(() {
      _selectedNominal = nominal;
      _jumlahUang = nominal.toDouble();
      _controller.text = _formatRupiah(nominal);
    });
  }

  void _onInputChanged(String? value) {
    final cleaned = (value ?? '').replaceAll(RegExp(r'[^0-9]'), '');
    setState(() {
      _jumlahUang = double.tryParse(cleaned) ?? 0;
      _selectedNominal = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Investasi Emas',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/investasi.png'),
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
                    title: 'Harga Emas Hari Ini',
                    noRek: 'Rp1.500.000/gram',
                    nama: 'naik 105 dari sebelumnya',
                    backgroundImage: 'assets/images/card2.png',
                  ),
                  const SizedBox(height: 15),
                  ListRound(
                    title: 'Total Emas',
                    subtitle: '+10% dari bulan lalu',
                    textRight: '1.238 gr',
                    icon: Icons.money_outlined,
                    borderColor: AppColors.orange,
                    iconBackgroundColor: AppColors.orange,
                    textRightColor: AppColors.darkGray,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.orange,
                  ),
                  const SizedBox(height: 15),
                  ListRound(
                    title: 'Nilai Sekarang',
                    subtitle: 'Total Investasi:\n Rp 1.550.000',
                    textRight: 'Rp1.500.000,-',
                    icon: Icons.trending_down,
                    borderColor: AppColors.primary,
                    iconBackgroundColor: AppColors.primary,
                    textRightColor: AppColors.darkGray,
                    textStyle: AppTextStyle.keteranganText,
                    subtitleColor: AppColors.primary,
                  ),
                  const SizedBox(height: 15),

                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Beli Emas Sekarang',
                            style: AppTextStyle.title18,
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      InputCustom(
                        label: 'Jumlah Uang (Rp)',
                        name: 'name',
                        controller: _controller,
                        onChanged: _onInputChanged,
                      ),

                      if (_isValid) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.primary),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: AppTextStyle.keteranganText4, 
                                  children: [
                                    const TextSpan(text: 'Emas yang didapat: '),
                                    TextSpan(
                                      text: '${_emasDidapat.toStringAsFixed(3)} gram',
                                      style: AppTextStyle.keteranganText.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                        color: AppColors.darkGray
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 4),
                              Text(
                                'Harga per gram: Rp1.500.000',
                                style: AppTextStyle.keteranganText2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: CardMenu(
                          title: '100rb',
                          showIcon: false,
                          showBorder: true,
                          borderColor: AppColors.yellow,
                          backgroundColor: _selectedNominal == 100000
                              ? AppColors.yellow.withOpacity(0.2)
                              : null,
                          titleStyle: AppTextStyle.textInfo.copyWith(
                            color: _selectedNominal == 100000
                                ? AppColors.orange
                                : AppColors.darkGray,
                          ),
                          onTap: () => _setNominal(100000),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CardMenu(
                          title: '500rb',
                          showIcon: false,
                          showBorder: true,
                          borderColor: AppColors.yellow,
                          backgroundColor: _selectedNominal == 500000
                              ? AppColors.yellow.withOpacity(0.2)
                              : null,
                          titleStyle: AppTextStyle.textInfo.copyWith(
                            color: _selectedNominal == 500000
                                ? AppColors.orange
                                : AppColors.darkGray,
                          ),
                          onTap: () => _setNominal(500000),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CardMenu(
                          title: '1jt',
                          showIcon: false,
                          showBorder: true,
                          borderColor: AppColors.yellow,
                          backgroundColor: _selectedNominal == 1000000
                              ? AppColors.yellow.withOpacity(0.2)
                              : null,
                          titleStyle: AppTextStyle.textInfo.copyWith(
                            color: _selectedNominal == 1000000
                                ? AppColors.orange
                                : AppColors.darkGray,
                          ),
                          onTap: () => _setNominal(1000000),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  AppButton(
                    text: 'Beli Emas',
                    onPressed: _isValid
                        ? () {
                            showPopupCustom(
                              context: context,
                              title: 'Investasi Emas',
                              message:
                                  'Pembelian investasi emas telah berhasil',
                              onButtonPressed: () {
                                Navigator.pop(context);
                                _resetForm();
                              },
                            );
                          }
                        : null,
                    height: 40,
                    mode: AppButtonMode.fullWidthNoIcon,
                    gradient: _isValid
                        ? AppColors.gradasi
                        : null,
                    backgroundColor: _isValid
                        ? null
                        : AppColors.grey,
                  ),
                  const SizedBox(height: 15),

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Riwayat Transaksi',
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
                        title: 'Beli Emas',
                        subtitle: '13 November 2025',
                        textRight: '0.476gram',
                        subRight: 'Rp500.000',
                        icon: Icons.money_outlined,
                        iconBackgroundColor: AppColors.success,
                        textRightColor: AppColors.success,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
                      ),
                      ListRiwayat(
                        title: 'Beli Emas',
                        subtitle: '1 November 2025',
                        textRight: '0.300gram',
                        subRight: 'Rp500.000',
                        icon: Icons.money_outlined,
                        iconBackgroundColor: AppColors.success,
                        textRightColor: AppColors.success,
                        textStyle: AppTextStyle.keteranganText,
                        subtitleColor: AppColors.grey,
                      ),
                      ListRiwayat(
                        title: 'Beli Emas',
                        subtitle: '1 November 2025',
                        textRight: '0.300gram',
                        subRight: 'Rp500.000',
                        icon: Icons.money_outlined,
                        iconBackgroundColor: AppColors.success,
                        textRightColor: AppColors.success,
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
