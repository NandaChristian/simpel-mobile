import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/tanyaKarir/detail_karir_page.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisKarir { kesehatan, perbankan }

class KarirData {
  final String nama;
  final String textTopR;
  final String textBottomR;
  final String textBottomL;
  final String jadwal;
  final String keterangan;
  final String harga;
  final String imagePath;
  final JenisKarir jenis;
  final String deskripsi;
  final List<String> sertifikasi;
  final List<String> keahlian;

  const KarirData({
    required this.nama,
    required this.textTopR,
    required this.textBottomR,
    required this.textBottomL,
    required this.jadwal,
    required this.keterangan,
    required this.harga,
    required this.imagePath,
    required this.jenis,
    required this.deskripsi,
    required this.sertifikasi,
    required this.keahlian,
  });
}

//Data Dummy
const List<KarirData> _dummyData = [
  KarirData(
    nama: 'Anatasya Riza',
    textTopR: 'Perbankan',
    textBottomR: 'PT Bank XXX',
    textBottomL: 'HRD',
    jadwal: 'Senin-Jumat | 08.00 - 16.00',
    keterangan: 'Online / Offline : Jakarta',
    harga: 'Rp150.000,-',
    imagePath: 'assets/images/foto2.png',
    jenis: JenisKarir.perbankan,
    deskripsi:
      'Membantu perusahaan dalam menyusun solusi pendanaan strategis yang mendukung ekspansi, optimalisasi arus kas, dan penguatan struktur modal.',
    sertifikasi: [
      'Sertfikasi Manajemen Risiko Level 1',
      'Sertifikasi Analisis Kredit Perbankan',
    ],
    keahlian: [
      'Menutup fasilitas kredit sindikasi Rp 120 M (2023).',
      'Meningkatkan pendapatan fee-based dari klien sebesar 18% YoY.',
      'Mempimpin negosiasi pembiayaan restrukturisasi sukses di tengah pandemi.'
    ]
  ),
  KarirData(
    nama: 'Rizky Pratama',
    textTopR: 'Perbankan',
    textBottomR: 'PT Bank Mandiri',
    textBottomL: 'Analis Kredit',
    jadwal: 'Senin-Jumat | 08.00 - 17.00',
    keterangan: 'Online / Offline : Jakarta',
    harga: 'Rp180.000,-',
    imagePath: 'assets/images/foto3.png',
    jenis: JenisKarir.perbankan,
    deskripsi:
      'Menganalisis kelayakan kredit nasabah secara mendalam untuk meminimalkan risiko pembiayaan dan meningkatkan kualitas portofolio bank.',
    sertifikasi: [
      'Sertifikasi Manajemen Risiko Level 2',
      'Sertifikasi Analisis Kredit',
    ],
    keahlian: [
      'Menganalisis lebih dari 500 proposal kredit.',
      'Menekan NPL hingga 2%.',
      'Menyusun laporan risiko bulanan.'
    ]
  ),
  KarirData(
    nama: 'Siti Aisyah',
    textTopR: 'Kesehatan',
    textBottomR: 'RS Sejahtera',
    textBottomL: 'Perawat',
    jadwal: 'Shift | 07.00 - 19.00',
    keterangan: 'Offline : Bandung',
    harga: 'Rp120.000,-',
    imagePath: 'assets/images/foto4.png',
    jenis: JenisKarir.kesehatan,
    deskripsi:
      'Memberikan pelayanan keperawatan profesional dan empatik untuk mendukung pemulihan pasien secara menyeluruh.',
    sertifikasi: [
      'STR Perawat Aktif',
      'Pelatihan BLS',
    ],
    keahlian: [
      'Perawatan pasien rawat inap.',
      'Monitoring tanda vital.',
      'Pendampingan pasca operasi.'
    ]
  ),
  KarirData(
    nama: 'Andi Wijaya',
    textTopR: 'Kesehatan',
    textBottomR: 'Klinik Sehat Bersama',
    textBottomL: 'Ahli Gizi',
    jadwal: 'Senin-Sabtu | 09.00 - 15.00',
    keterangan: 'Online / Offline : Yogyakarta',
    harga: 'Rp150.000,-',
    imagePath: 'assets/images/foto6.png',
    jenis: JenisKarir.kesehatan,
    deskripsi:
      'Menyusun program nutrisi seimbang sesuai kebutuhan pasien untuk meningkatkan kesehatan dan mencegah penyakit.',
    sertifikasi: [
      'STR Ahli Gizi',
      'Pelatihan Diet Terapeutik',
    ],
    keahlian: [
      'Konsultasi diet.',
      'Penyusunan menu sehat.',
      'Monitoring status gizi.'
    ]
  ),
  KarirData(
    nama: 'Dewi Lestari',
    textTopR: 'Perbankan',
    textBottomR: 'PT Bank BCA',
    textBottomL: 'Relationship Manager',
    jadwal: 'Senin-Jumat | 08.00 - 16.30',
    keterangan: 'Online / Offline : Surabaya',
    harga: 'Rp200.000,-',
    imagePath: 'assets/images/foto5.png',
    jenis: JenisKarir.perbankan,
    deskripsi:
      'Mengelola hubungan dengan klien korporasi melalui layanan konsultasi keuangan dan solusi perbankan yang optimal.',
    sertifikasi: [
      'Certified Wealth Management',
      'Relationship Management Training',
    ],
    keahlian: [
      'Mengelola 80+ klien aktif.',
      'Meningkatkan dana pihak ketiga 25%.',
      'Menyusun strategi loyalitas klien.'
    ]
  ),
];

class TanyaKarirPage extends StatefulWidget {
  const TanyaKarirPage({super.key});

  @override
  State<TanyaKarirPage> createState() => _TanyaKarirPageState();
}

class _TanyaKarirPageState extends State<TanyaKarirPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Kesehatan, 2: Perbankan

  List<KarirData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisKarir.kesehatan)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisKarir.perbankan)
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
        title: 'Tanya Karir',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/mencari.png'),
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
                        label: 'Kesehatan',
                      ),
                      NavItem(icon: Icons.money_outlined, label: 'Perbankan'),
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
                                        DetailKarirPage(data: item),
                                    ),
                                  );
                                },
                                title: item.nama,
                                subtitle: '',
                                topRightText: item.textTopR,
                                bottomLeftText: item.textBottomL,
                                bottomRightText: item.textBottomR,
                                keteranganInfoList: [
                                  InfoItem(
                                    icon: Icons.calendar_today_sharp,
                                    keterangan: item.jadwal,
                                  ),
                                  InfoItem(
                                    icon: Icons.pin_drop_outlined,
                                    keterangan: item.keterangan,
                                  ),
                                  InfoItem(icon: Icons.money, keterangan: item.harga),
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
