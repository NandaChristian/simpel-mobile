import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/card_menu.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/kotak_warna.dart';
import 'package:simpel/widgets/list_heal.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import 'package:simpel/widgets/popup_custom.dart';

class TambahTargetPage extends StatefulWidget {
  const TambahTargetPage({super.key});

  @override
  State<TambahTargetPage> createState() => _TambahTargetPageState();
}

  class _TambahTargetPageState extends State<TambahTargetPage> {
  int _selectedIconIndex = 0;
  Color _selectedColor = AppColors.primary;

  final List<Map<String, dynamic>> _iconList = [
    {'title': 'Gadget', 'icon': Icons.smartphone_outlined},
    {'title': 'Liburan', 'icon': Icons.airplanemode_active_outlined},
    {'title': 'Pendidikan', 'icon': Icons.school_outlined},
    {'title': 'Kesehatan', 'icon': Icons.health_and_safety_outlined},
    {'title': 'Hiburan', 'icon': Icons.games_outlined},
    {'title': 'Rumah', 'icon': Icons.home_outlined},
    {'title': 'Target Umum', 'icon': Icons.circle_outlined},
    {'title': 'Dana Darurat', 'icon': Icons.wallet_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Target Baru',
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
                    'Tambah Target Baru',
                    style: AppTextStyle.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  InputCustom(label: 'Nama Target', name: 'name'),
                  const SizedBox(height: 8),
                  InputCustom(label: 'Target Jumlah (Rp)', name: 'name'),
                  const SizedBox(height: 8),
                  InputCustom(label: 'Nominal Awal (Rp)', name: 'name'),

                  const SizedBox(height: 10),
                  Text(
                    'Pilih Ikon',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGray,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    children: List.generate(_iconList.length, (index) {
                      final isSelected = _selectedIconIndex == index;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedIconIndex = index),
                        child: CardMenu(
                          title: _iconList[index]['title'],
                          icon: _iconList[index]['icon'],
                          showBorder: true,
                          titleStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: isSelected ? _selectedColor : AppColors.darkGray,
                          ),
                          borderColor: isSelected ? _selectedColor : AppColors.lightGrey,
                          iconColor: isSelected ? _selectedColor : AppColors.darkGray,
                          backgroundColor: isSelected ? _selectedColor.withOpacity(0.1) : Colors.white,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Pilih Warna Ikon',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGray,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 6,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    children: [
                      AppColors.primary,
                      AppColors.purple,
                      AppColors.success,
                      AppColors.danger,
                      AppColors.yellow,
                      AppColors.purple3,
                    ].map((color) {
                      final isSelected = _selectedColor == color;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedColor = color),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            KotakWarna(
                              background: color,
                              showBorder: isSelected,
                              borderColor: Colors.black26,
                            ),
                            if (isSelected)
                              const Icon(Icons.check, color: Colors.white, size: 20),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 10.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.primary)
                    ),
                    child: 
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.circle_outlined,
                                  size: 20,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Preview Target',
                                  style: AppTextStyle.text,
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                              ),
                              child: ListHeal(
                                title: 'Nama Target', 
                                subtitle: 'Target: Rp', 
                                textRight: '..%/100%', 
                                icon: Icons.home_outlined, 
                                iconBackgroundColor: AppColors.purple, 
                                subtitleColor: AppColors.primary,
                              ),
                            )
                          ],
                        ),
                  ),
                  const SizedBox(height: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppButton(
                        text: 'Tambah Target',
                        onPressed: () {
                          showPopupCustom(
                            context: context,
                            title: 'Target Baru',
                            message:
                                'Target baru telah berhasil ditambahkan. Tetap semangat untuk mencapai target Anda!',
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
}
