import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/universitas/detail_univ_page.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisUniversitas { negeri, swasta }

class UniversitasData {
  final String nama;
  final String lokasi;
  final String akreditas;
  final int jumlahProdi;
  final String imagePath;
  final JenisUniversitas jenis;
  final String akreditasText;
  final String noTelp;
  final String urutan;
  final String web;
  final List<String> prodi;

  const UniversitasData({
    required this.nama,
    required this.lokasi,
    required this.akreditas,
    required this.jumlahProdi,
    required this.imagePath,
    required this.jenis,
    required this.akreditasText,
    required this.noTelp,
    required this.urutan,
    required this.web,
    required this.prodi,
  });
}

//Data Dummy
const List<UniversitasData> _dummyData = [
  UniversitasData(
    nama: 'Universitas Panca Sakti',
    lokasi: 'Tegal, Jawa Tengah',
    akreditas: 'B',
    jumlahProdi: 3,
    imagePath: 'assets/images/panca.png',
    jenis: JenisUniversitas.negeri,
    akreditasText: 'Akreditas A',
    noTelp: '0283123456',
    urutan: 'Kampus terbaik nomor 2',
    web: 'https://www.upstegal.ac.id',
    prodi: ['S1 Sastra Bahasa', 'S1 Manajemen', 'S1 Ilmu Komunikasi'],
  ),
  UniversitasData(
    nama: 'Politeknik Harapan Bersama',
    lokasi: 'Semarang, Jawa Tengah',
    akreditas: 'A',
    jumlahProdi: 4,
    imagePath: 'assets/images/poli.png',
    jenis: JenisUniversitas.negeri,
    akreditasText: 'Akreditas A',
    noTelp: '0283123456',
    urutan: 'Kampus terbaik nomor 1',
    web: 'https://www.upstegal.ac.id',
    prodi: ['S1 Sastra Bahasa', 'S1 Manajemen', 'S1 Teknologi Informasi', 'S1 Sistem Informasi'],
  ),
  UniversitasData(
    nama: 'Universitas Nusa Bangsa',
    lokasi: 'Malang, Jawa Timur',
    akreditas: 'B',
    jumlahProdi: 3,
    imagePath: 'assets/images/univ1.png',
    jenis: JenisUniversitas.swasta,
    akreditasText: 'Akreditas A',
    noTelp: '0283123456',
    urutan: 'Kampus terbaik nomor 4',
    web: 'https://www.upstegal.ac.id',
    prodi: ['S1 Sastra Bahasa', 'S1 Desain Komunikasi Visual', 'S1 Ilmu Komunikasi'],
  ),
  UniversitasData(
    nama: 'Universitas Mandala Bina',
    lokasi: 'Surabaya, Jawa Timur',
    akreditas: 'A',
    jumlahProdi: 4,
    imagePath: 'assets/images/univ2.png',
    jenis: JenisUniversitas.swasta,
    akreditasText: 'Akreditas A',
    noTelp: '0283123456',
    urutan: 'Kampus terbaik nomor 4',
    web: 'https://www.upstegal.ac.id',
    prodi: ['S1 Sastra Bahasa', 'S1 Manajemen', 'S1 Ilmu Komunikasi', 'S1 Perpajakan'],
  ),
  UniversitasData(
    nama: 'Universitas Indramayu',
    lokasi: 'Boyolali, Jawa Tengah',
    akreditas: 'B',
    jumlahProdi: 3,
    imagePath: 'assets/images/univ3.png',
    jenis: JenisUniversitas.negeri,
    akreditasText: 'Akreditas A',
    noTelp: '0283123456',
    urutan: 'Kampus terbaik nomor 5',
    web: 'https://www.upstegal.ac.id',
    prodi: ['S1 Akuntansi', 'S1 Manajemen', 'S1 Ilmu Komunikasi'],
  ),
  
];


class UniversitasPage extends StatefulWidget {
  const UniversitasPage({super.key});

  @override
  State<UniversitasPage> createState() => _UniversitasPageState();
}

class _UniversitasPageState extends State<UniversitasPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Negeri, 2: Swasta

  List<UniversitasData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisUniversitas.negeri)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisUniversitas.swasta)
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
        title: 'Universitas',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/wisuda.png'),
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
                      NavItem(icon: Icons.backpack, label: 'Universitas Negeri'),
                      NavItem(icon: Icons.backpack, label: 'Universitas Swasta'),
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
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                        DetailUnivPage(data: item),
                                    ),
                                  );
                                },
                                title: item.nama,
                                subtitle: item.lokasi,
                                showSubtitleBelow: true,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.badge,
                                    keterangan: 'Akreditasi',
                                    showBadge: true,
                                    badgeText: item.akreditas
                                  ),
                                  InfoItem(
                                    icon: Icons.info_outline,
                                    keterangan: 'Jumlah Prodi',
                                    showBadge: true,
                                    badgeText: item.jumlahProdi.toString(),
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
