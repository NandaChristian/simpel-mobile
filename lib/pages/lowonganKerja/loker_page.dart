import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import 'detail_loker_page.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisLoker { perbankan, teknologiDigital }

class LokerData {
  final String judul;
  final String nama;
  final String alamat;
  final String kategori;
  final String gaji;
  final String imagePath;
  final JenisLoker jenis;
  final String noTelp;
  final String email;
  final String tanggal;
  final String deskripsiJob;
  final String deskripsiKerja;
  final List<String> keahlian;

  const LokerData({
    required this.judul,
    required this.nama,
    required this.alamat,
    required this.kategori,
    required this.gaji,
    required this.imagePath,
    required this.jenis,
    required this.deskripsiKerja,
    required this.deskripsiJob,
    required this.noTelp,
    required this.email,
    required this.tanggal,
    required this.keahlian,
  });
}

//Data Dummy
const List<LokerData> _dummyData = [
  LokerData(
    judul: 'Finance',
    nama: 'PT. GroupHug',
    alamat: 'Jl. Laben No. 2 Toko Kilau Mode, RT 01, RW 09, Tegal',
    kategori: 'Part Time',
    gaji: 'Rp3.000.000 - Rp5.000.000',
    imagePath: 'assets/images/finance1.jpg',
    jenis: JenisLoker.perbankan,
    deskripsiKerja: 'Pramusaji.',
    deskripsiJob: 'Pelayan Restoran.',
    noTelp: '0283123456',
    email: 'aldi.bhaz10@gmail.com',
    tanggal: '26 September  - 31 Desember 2025',
    keahlian: [
      'Paham Office Excel',
      'Lulusan Akuntansi',
    ],
  ),
  LokerData(
    judul: 'Staff Keuangan',
    nama: 'PT. Sentra Finansial',
    alamat: 'Jl. Ahmad Yani No. 15, Semarang',
    kategori: 'Full Time',
    gaji: 'Rp4.000.000 - Rp6.000.000',
    imagePath: 'assets/images/finance2.jpg',
    jenis: JenisLoker.perbankan,
    deskripsiKerja: 'Mengelola administrasi keuangan perusahaan.',
    deskripsiJob: 'Staff administrasi yang bertugas mencatat transaksi dan laporan keuangan.',
    noTelp: '0247654321',
    email: 'hrd@sentrafinansial.co.id',
    tanggal: '1 Maret - 30 Juni 2026',
    keahlian: [
      'Menguasai Microsoft Excel',
      'Lulusan Akuntansi/Manajemen',
    ],
  ), 
  LokerData(
    judul: 'Customer Service',
    nama: 'PT. Bank Nusantara',
    alamat: 'Jl. Gatot Subroto No. 88, Jakarta',
    kategori: 'Full Time',
    gaji: 'Rp4.500.000 - Rp6.500.000',
    imagePath: 'assets/images/finance3.jpg',
    jenis: JenisLoker.perbankan,
    deskripsiKerja: 'Melayani kebutuhan dan keluhan nasabah.',
    deskripsiJob: 'Memberikan pelayanan perbankan secara profesional kepada nasabah.',
    noTelp: '0215566778',
    email: 'rekrutmen@banknusantara.co.id',
    tanggal: '10 Februari - 10 Mei 2026',
    keahlian: [
      'Komunikasi yang baik',
      'Berpenampilan rapi',
    ],
  ),
  LokerData(
    judul: 'Flutter Developer',
    nama: 'PT. Tech Solusi Indonesia',
    alamat: 'Jl. Raya ITS No. 10, Surabaya',
    kategori: 'Full Time',
    gaji: 'Rp6.000.000 - Rp9.000.000',
    imagePath: 'assets/images/teknologi1.jpg',
    jenis: JenisLoker.teknologiDigital,
    deskripsiKerja: 'Mengembangkan aplikasi mobile berbasis Flutter.',
    deskripsiJob: 'Membangun dan memelihara aplikasi Android dan iOS.',
    noTelp: '0314455667',
    email: 'career@techsolusi.id',
    tanggal: '15 Maret - 15 Juni 2026',
    keahlian: [
      'Flutter & Dart',
      'REST API',
    ],
  ), 
  LokerData(
    judul: 'UI/UX Designer',
    nama: 'PT. Digital Kreasi',
    alamat: 'Jl. Sudirman No. 45, Bandung',
    kategori: 'Remote',
    gaji: 'Rp5.000.000 - Rp8.000.000',
    imagePath: 'assets/images/teknologi2.jpg',
    jenis: JenisLoker.teknologiDigital,
    deskripsiKerja: 'Merancang tampilan dan pengalaman pengguna aplikasi.',
    deskripsiJob: 'Mendesain antarmuka aplikasi yang menarik dan mudah digunakan.',
    noTelp: '0229988776',
    email: 'hrd@digitalkreasi.id',
    tanggal: '5 Januari - 5 April 2026',
    keahlian: [
      'Figma / Adobe XD',
      'User Research',
    ],
  ),
];

class LokerPage extends StatefulWidget {
  const LokerPage({super.key});

  @override
  State<LokerPage> createState() => _LokerPageState();
}

class _LokerPageState extends State<LokerPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Perbankan, 2: Teknologi Digital

  List<LokerData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisLoker.perbankan)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisLoker.teknologiDigital)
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
        title: 'Lowongan Pekerjaan',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/cv.png'),
          const SizedBox(height: 5),
          Text('support by Bankir Academy', style: AppTextStyle.textSupport),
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
                      NavItem(icon: Icons.backpack, label: 'Perbankan'),
                      NavItem(icon: Icons.backpack, label: 'Teknologi Digital'),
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
                                        DetailLokerPage(data: item),
                                    ),
                                  );
                                },
                                title: item.judul,
                                subtitle: item.nama,
                                showSubtitleBelow: true,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.pin_drop_outlined,
                                    keterangan: item.alamat
                                  ),
                                  InfoItem(
                                    icon: Icons.info_outline,
                                    keterangan: item.kategori,
                                  ),
                                  InfoItem(
                                    icon: Icons.money,
                                    keterangan: item.gaji,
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
