import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/layananKesehatan/detail_kesehatan_page.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisLayanan { rumahSakit, puskesmas }

class LayananKesehatanData {
  final String nama;
  final String lokasi;
  final int jumlahLayanan;
  final String imagePath;
  final JenisLayanan jenis;
  final String deskripsi;
  final String noTelp;
  final List<String> pelayanan;

  const LayananKesehatanData({
    required this.nama,
    required this.lokasi,
    required this.jumlahLayanan,
    required this.imagePath,  
    required this.jenis,
    required this.deskripsi,
    required this.noTelp,
    required this.pelayanan,
  });
}

//Data Dummy
const List<LayananKesehatanData> _dummyData = [
  LayananKesehatanData(
    nama: 'RS Mitra Keluarga',
    lokasi: 'Tegal, Jawa Tengah',
    jumlahLayanan: 8,
    imagePath: 'assets/images/rs2.png',
    jenis: JenisLayanan.rumahSakit,
    deskripsi: 'RS Mitra Keluarga berdiri sejak 10 Januari 1985. Bermula dari klinik umum yang kemudian berkembang menjadi rumah sakit dengan berbagai layanan spesialis.',
    noTelp: '0283123456',
    pelayanan: ['Rawat Jalan', 'Rawat Inap', 'Rawat Darurat', 'Laboratorium', 'Radiologi'],
  ),
  LayananKesehatanData(
    nama: 'RS Sumber Kasih',
    lokasi: 'Cirebon, Jawa Barat',
    jumlahLayanan: 6,
    imagePath: 'assets/images/rs1.png',
    jenis: JenisLayanan.rumahSakit,
    deskripsi: 'RS Sumber Kasih berdiri sejak 19 Juli 1978. Bermula dari klinik bidan yang kemudian berkembang menjadi Rumah Sakit Ibu dan Anak.',
    noTelp: '0231987654',
    pelayanan: ['Rawat Jalan', 'Rawat Inap', 'Rawat Darurat', 'Kebidanan'],
  ),
  LayananKesehatanData(
    nama: 'RS Sehat Sejahtera',
    lokasi: 'Semarang, Jawa Tengah',
    jumlahLayanan: 10,
    imagePath: 'assets/images/rs3.png',
    jenis: JenisLayanan.rumahSakit,
    deskripsi: 'RS Sehat Sejahtera hadir sejak tahun 1990 untuk melayani masyarakat Semarang dan sekitarnya dengan fasilitas modern dan tenaga medis profesional.',
    noTelp: '024567890',
    pelayanan: ['Rawat Jalan', 'Rawat Inap', 'Rawat Darurat', 'ICU', 'Bedah', 'Rehabilitasi'],
  ),
  LayananKesehatanData(
    nama: 'Puskesmas Sentra Medika',
    lokasi: 'Karang Anyar, Jawa Tengah',
    jumlahLayanan: 4,
    imagePath: 'assets/images/rs4.png',
    jenis: JenisLayanan.puskesmas,
    deskripsi: 'Puskesmas Sentra Medika melayani masyarakat kecamatan Karang Anyar dengan berbagai program kesehatan dasar dan promotif.',
    noTelp: '0271334455',
    pelayanan: ['Pemeriksaan Umum', 'KIA', 'Imunisasi', 'Gizi'],
  ),
  LayananKesehatanData(
    nama: 'Puskesmas Brebes',
    lokasi: 'Brebes, Jawa Tengah',
    jumlahLayanan: 3,
    imagePath: 'assets/images/rs5.png',
    jenis: JenisLayanan.puskesmas,
    deskripsi: 'Puskesmas Brebes hadir untuk memenuhi kebutuhan kesehatan dasar masyarakat Brebes dengan pelayanan yang ramah dan terjangkau.',
    noTelp: '0283556677',
    pelayanan: ['Pemeriksaan Umum', 'KIA', 'Imunisasi'],
  ),
  LayananKesehatanData(
    nama: 'Puskesmas Pemalang',
    lokasi: 'Pemalang, Jawa Tengah',
    jumlahLayanan: 5,
    imagePath: 'assets/images/rs6.png',
    jenis: JenisLayanan.puskesmas,
    deskripsi: 'Puskesmas Pemalang melayani masyarakat dengan program kesehatan komprehensif mulai dari promotif, preventif, hingga kuratif.',
    noTelp: '0284778899',
    pelayanan: ['Pemeriksaan Umum', 'KIA', 'Imunisasi', 'Gizi', 'Kesehatan Jiwa'],
  ),
];

class LayananKesehatanPage extends StatefulWidget {
  const LayananKesehatanPage({super.key});

  @override
  State<LayananKesehatanPage> createState() => _LayananKesehatanPageState();
}

class _LayananKesehatanPageState extends State<LayananKesehatanPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Rumah Sakit, 2: Puskesmas

  List<LayananKesehatanData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisLayanan.rumahSakit)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisLayanan.puskesmas)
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
        title: 'Layanan Kesehatan',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/sehat.png'),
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
                      NavItem(
                          icon: Icons.health_and_safety_outlined,
                          label: 'Rumah Sakit'),
                      NavItem(
                          icon: Icons.health_and_safety_outlined,
                          label: 'Puskesmas'),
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
                                        DetailKesehatanPage(data: item),
                                    ),
                                  );
                                },
                                title: item.nama,
                                subtitle: item.lokasi,
                                showSubtitleBelow: true,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.info_outline,
                                    keterangan: 'Jumlah Layanan',
                                    showBadge: true,
                                    badgeText: item.jumlahLayanan.toString(),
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
