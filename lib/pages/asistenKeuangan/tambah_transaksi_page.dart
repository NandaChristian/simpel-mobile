import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/card_menu.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import 'package:simpel/widgets/popup_custom.dart';

class TambahTransaksiPage extends StatefulWidget {
  const TambahTransaksiPage({super.key});

  @override
  State<TambahTransaksiPage> createState() => _TambahTransaksiPageState();
}

class _TambahTransaksiPageState extends State<TambahTransaksiPage> {
  int _selectedTab = 0; // 0 = Pengeluaran, 1 = Pemasukan
  int _selectedCategory = -1;

  final List<Map<String, dynamic>> _pengeluaranCategories = [
    {'title': 'Makanan', 'icon': Icons.food_bank_outlined},
    {'title': 'Transport', 'icon': Icons.train_outlined},
    {'title': 'Pendidikan', 'icon': Icons.school_outlined},
    {'title': 'Komunikasi', 'icon': Icons.smartphone_outlined},
    {'title': 'Belanja', 'icon': Icons.trolley},
    {'title': 'Hiburan', 'icon': Icons.camera_roll_outlined},
    {'title': 'Kesehatan', 'icon': Icons.health_and_safety_outlined},
    {'title': 'Olahraga', 'icon': Icons.sports_soccer_outlined},
  ];

  final List<Map<String, dynamic>> _pemasukanCategories = [
    {'title': 'Uang Saku', 'icon': Icons.account_balance_wallet_outlined},
    {'title': 'Parttime', 'icon': Icons.work_outline},
    {'title': 'Hadiah', 'icon': Icons.card_giftcard_outlined},
    {'title': 'Lainnya', 'icon': Icons.auto_awesome_outlined},
  ];

  List<Map<String, dynamic>> get _currentCategories =>
      _selectedTab == 0 ? _pengeluaranCategories : _pemasukanCategories;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Transaksi Baru',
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
                    'Tambah Transaksi Baru',
                    style: AppTextStyle.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  InputCustom(label: 'Nama Transaksi', name: 'name'),
                  const SizedBox(height: 8),
                  InputCustom(label: 'Jumlah (Rp)', name: 'name'),
                  
                  const SizedBox(height: 10),
                  Text(
                    'Pilih Kategori',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGray,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Tab Pengeluaran / Pemasukan
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: AppColors.primary)
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      children: [
                        _buildTab(index: 0, label: 'Pengeluaran'),
                        _buildTab(index: 1, label: 'Pemasukan'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    children: List.generate(_currentCategories.length, (index) {
                      final category = _currentCategories[index];
                      final isSelected = _selectedCategory == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = index;
                          });
                        },
                        child: CardMenu(
                          title: category['title'],
                          icon: category['icon'],
                          iconColor: isSelected ? AppColors.primary : AppColors.darkGray,
                          backgroundColor: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.white,
                          showBorder: true,
                          titleStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.darkGray,
                          ),
                          borderColor: isSelected
                              ? AppColors.primary
                              : AppColors.lightGrey,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  
                  InputCustom(
                    label: 'Tanggal', 
                    name: 'name'
                  ),
                  const SizedBox(height: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppButton(
                        text: 'Tambah Transaksi',
                        onPressed: () {
                          showPopupCustom(
                            context: context,
                            title: 'Transaksi Baru',
                            message:
                                'Data transaksi baru telah berhasil ditambahkan',
                            showCloseButton: true,
                            onButtonPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                          );
                        },
                        height: 40,
                        mode: AppButtonMode.fullWidthNoIcon,
                      ),

                      const SizedBox(height: 15),
                      Text('Batal', style: AppTextStyle.keteranganText),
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
  Widget _buildTab({required int index, required String label}) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
            _selectedCategory = -1; // Reset pilihan kategori saat ganti tab
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(26),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyle.keteranganText4
          ),
        ),
      ),
    );
  }
}
