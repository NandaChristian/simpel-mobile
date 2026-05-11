import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bimbinganBelajar/detail_bimbel_page.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisBimbel { saintek, soshum, perbankan }

class BimbelData {
  final String judul;
  final String nama;
  final String jadwal;
  final String waktu;
  final String ket;
  final String harga;
  final String imagePath;
  final JenisBimbel jenis;
  final String deskripsi;
  final List<String> rekomen;

  const BimbelData({
    required this.judul,
    required this.nama,
    required this.jadwal,
    required this.waktu,
    required this.ket,
    required this.harga,
    required this.imagePath,  
    required this.jenis,
    required this.deskripsi,
    required this.rekomen,
  });
}

//Data Dummy
const List<BimbelData> _dummyData = [
  BimbelData(
    judul: 'Mengenal tentang Artificial Intelligence',
    nama: 'Arif Setiawan, S.PD',
    jadwal: 'Senin, 17 November 2025 s.d Senin, 5 Desember 2025 (Hari Kerja)',
    waktu: '13.00 - 17.00 WIB',
    ket: 'Offline : Jakarta',
    harga: 'Rp550.000,-',
    imagePath: 'assets/images/ai.png',
    jenis: JenisBimbel.saintek,
    deskripsi: 'Dikelas ini, Anda akan belajar mulai dari perkenalan hingga final project sederhana secara berkelompok.',
    rekomen: ['Mahasiswa Informatika, Sistem Informasi', 'Umum (yang ingin belajar tentang AI)'],
  ),
  BimbelData(
    judul: 'Mengenal tentang Dunia Perbankan',
    nama: 'Agus Setiawan, S.Ak',
    jadwal: 'Senin, 17 November 2025 s.d Senin, 5 Desember 2025 (Hari Kerja)',
    waktu: '13.00 - 17.00 WIB',
    ket: 'Offline : Bogor',
    harga: 'Rp500.000,-',
    imagePath: 'assets/images/perbankan.jpg',
    jenis: JenisBimbel.perbankan,
    deskripsi: 'Dikelas ini, Anda akan belajar mulai dari perkenalan hingga final project sederhana secara berkelompok.',
    rekomen: ['Mahasiswa Akuntansi dan Perpajakan', 'Umum (yang ingin belajar tentang Perbankan)'],
  ),
  BimbelData(
    judul: 'Mengenal tentang Hukum',
    nama: 'Indah, S.H',
    jadwal: 'Senin, 17 November 2025 s.d Senin, 5 Desember 2025 (Hari Kerja)',
    waktu: '13.00 - 17.00 WIB',
    ket: 'Offline : Malang',
    harga: 'Rp600.000,-',
    imagePath: 'assets/images/hukum.jpg',
    jenis: JenisBimbel.soshum,
    deskripsi: 'Dikelas ini, Anda akan belajar mulai dari perkenalan hingga final project sederhana secara berkelompok.',
    rekomen: ['Mahasiswa Hukum', 'Umum (yang ingin belajar tentang Hukum)'],
  ),
  BimbelData(
    judul: 'Mengenal tentang Website',
    nama: 'Krisna, S.Kom',
    jadwal: 'Senin, 17 November 2025 s.d Senin, 5 Desember 2025 (Hari Kerja)',
    waktu: '13.00 - 17.00 WIB',
    ket: 'Offline : Semarang',
    harga: 'Rp600.000,-',
    imagePath: 'assets/images/website.jpg',
    jenis: JenisBimbel.saintek,
    deskripsi: 'Dikelas ini, Anda akan belajar mulai dari perkenalan hingga final project sederhana secara berkelompok.',
    rekomen: ['Mahasiswa Teknologi Informasi', 'Umum (yang ingin belajar tentang Website)'],
  ),
  BimbelData(
    judul: 'Mengenal tentang Investasi',
    nama: 'Adi Jaya, S.Ak',
    jadwal: 'Senin, 17 November 2025 s.d Senin, 5 Desember 2025 (Hari Kerja)',
    waktu: '13.00 - 17.00 WIB',
    ket: 'Offline : Tegal',
    harga: 'Rp300.000,-',
    imagePath: 'assets/images/inves.jpg',
    jenis: JenisBimbel.perbankan,
    deskripsi: 'Dikelas ini, Anda akan belajar mulai dari perkenalan hingga final project sederhana secara berkelompok.',
    rekomen: ['Mahasiswa Perpajakan', 'Umum (yang ingin belajar tentang Investasi)'],
  ),
  
];

class BimbelPage extends StatefulWidget {
  const BimbelPage({super.key});

  @override
  State<BimbelPage> createState() => _BimbelPageState();
}

class _BimbelPageState extends State<BimbelPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Saintek, 2: Soshum, 3: Perbankan

  List<BimbelData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisBimbel.saintek)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisBimbel.soshum)
            .toList();
      case 3:
        return _dummyData
            .where((e) => e.jenis == JenisBimbel.perbankan)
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
        title: 'Bimbingan Belajar',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/sains.png'),
          const SizedBox(height: 5),
          Text('support by Perbamida University', style: AppTextStyle.textSupport),
          const SizedBox(height: 15),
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
                      NavItem(icon: Icons.computer_outlined, label: 'SAINTEK'),
                      NavItem(icon: Icons.computer_outlined, label: 'SOSHUM'),
                      NavItem(icon: Icons.computer_outlined, label: 'Perbankan'),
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
                                        DetailBimbelPage(data: item),
                                    ),
                                  );
                                },
                                title: item.judul,
                                subtitle: item.nama,
                                showSubtitleBelow: true,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.calendar_today_outlined,
                                    keterangan: item.jadwal,
                                    showBadge: false
                                  ),
                                  InfoItem(
                                    icon: Icons.watch_outlined,
                                    keterangan: item.waktu,
                                    showBadge: false
                                  ),
                                  InfoItem(
                                    icon: Icons.pin_drop_outlined,
                                    keterangan: item.ket,
                                    showBadge: false
                                  ),
                                  InfoItem(
                                    icon: Icons.money,
                                    keterangan: item.harga,
                                    showBadge: false
                                  ),
                                ],
                                imagePath: item.imagePath,
                              );
                            },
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
