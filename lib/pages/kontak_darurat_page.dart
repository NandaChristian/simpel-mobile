import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../widgets/navbar_dash.dart';

enum JenisKontak { ambulan, pemadam }

class KontakData {
  final String nama;
  final String imagePath;
  final JenisKontak jenis;
  final String noTelp;

  const KontakData({
    required this.nama,
    required this.imagePath,
    required this.jenis,
    required this.noTelp,
  });
}

//Data Dummy
const List<KontakData> _dummyData = [
  KontakData(
    nama: 'Pemadam Kebakaran',
    imagePath: 'assets/images/pemadam.png',
    jenis: JenisKontak.pemadam,
    noTelp: '0283123456',
  ),
  KontakData(
    nama: 'Ambulan RS Mitra Siaga',
    imagePath: 'assets/images/ambulan.png',
    jenis: JenisKontak.ambulan,
    noTelp: '0283123456',
  ),
  KontakData(
    nama: 'Ambulan RS Bina Mitra',
    imagePath: 'assets/images/ambulan.png',
    jenis: JenisKontak.ambulan,
    noTelp: '0283123456',
  ),
  KontakData(
    nama: 'Pemadam Kebakaran Pusat Tegal',
    imagePath: 'assets/images/pemadam.png',
    jenis: JenisKontak.pemadam,
    noTelp: '0283123456',
  ),
  KontakData(
    nama: 'Pemadam Kebakaran Indonesia',
    imagePath: 'assets/images/pemadam.png',
    jenis: JenisKontak.pemadam,
    noTelp: '0283123456',
  ),
];

class KontakDaruratPage extends StatefulWidget {
  const KontakDaruratPage({super.key});

  @override
  State<KontakDaruratPage> createState() => _KontakDaruratPageState();
}

class _KontakDaruratPageState extends State<KontakDaruratPage> {
  int _selectedIndex = 0; // 0: Semua, 1: ambulan, 2: pemadam

  List<KontakData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisKontak.ambulan)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisKontak.pemadam)
            .toList();
      default:
        return _dummyData;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Kontak Darurat',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/customer-service.png'),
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
              child: Column(
                children: [
                  ButtonNav(
                    selectedIndex: _selectedIndex,
                    onItemSelected: (index) {
                      setState(() => _selectedIndex = index);
                    },
                    items: [
                      NavItem(icon: Icons.list, label: 'Semua'),
                      NavItem(icon: Icons.backpack, label: 'Ambulan'),
                      NavItem(icon: Icons.backpack, label: 'Pemadam Kebakaran'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: _filteredData.isEmpty
                        ? const Center(
                            child: Text('Tidak ada data tersedia.'),
                          )
                        : ListView.separated(
                            itemCount: _filteredData.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final item = _filteredData[index];
                              return InfoCard(         
                                title: item.nama,
                                subtitle: '',
                                showSubtitleBelow: false,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.call,
                                    keterangan: item.noTelp,
                                    showCopyIcon: true,
                                    showButton: true,
                                    buttonText: 'Telepon',
                                    phoneNumber: item.noTelp,
                                    enableButton: true,
                                  ),
                                ],
                                imagePath: item.imagePath,
                              );
                            }
                        ),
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
