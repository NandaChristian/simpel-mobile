import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/ideBisnis/detail_bisnis_page.dart';
import 'package:simpel/widgets/button_nav.dart';
import 'package:simpel/widgets/info_card.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import '../../../widgets/navbar_dash.dart';

enum JenisBisnis { teknologi, bisnis }

class IdeBisnisData {
  final String nama;
  final String keterangan;
  final String imagePath;
  final JenisBisnis jenis;
  final String deskripsi;

  const IdeBisnisData({
    required this.nama,
    required this.keterangan,
    required this.imagePath,
    required this.jenis,
    required this.deskripsi,
  });
}

//Data Dummy
const List<IdeBisnisData> _dummyData = [
  IdeBisnisData(
    nama: 'Bisnis Teknologi Website Development',
    keterangan:
      'Website adalah salah satu contoh produk yang saat ini sudah menjadi salah satu hal yang wajib dimiliki oleh sebuah bisnis',
    imagePath: 'assets/images/bisnis.png',
    jenis: JenisBisnis.bisnis,
    deskripsi:
      'Ada banyak manfaat memiliki website untuk sebuah bisnis, diantaranya meningkatkan kredibilitas, memperkenalkan profil, media promosi, media komunikasi, dan lain sebagainya. \n Maka dari itu, peluang untuk membuat usaha web developer saat ini sangat tepat, banyak orang yang membutuhkan mulai dari kelas pribadi, kelas bisnis, hingga kelas korporat',
  ),
  IdeBisnisData(
    nama: 'Teknologi AI',
    keterangan:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    imagePath: 'assets/images/bisnis2.jpg',
    jenis: JenisBisnis.teknologi,
    deskripsi:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. \n It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.'
  ),
  IdeBisnisData(
    nama: 'Bisnis UMKM',
    keterangan:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    imagePath: 'assets/images/bisnis3.jpg',
    jenis: JenisBisnis.bisnis,
    deskripsi:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. \n It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.'
  ),
  IdeBisnisData(
    nama: 'Teknologi Machine Learning',
    keterangan:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    imagePath: 'assets/images/bisnis4.jpg',
    jenis: JenisBisnis.teknologi,
    deskripsi:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. \n It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.'
  ),
  IdeBisnisData(
    nama: 'Bisnis Website',
    keterangan:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    imagePath: 'assets/images/bisnis5.jpg',
    jenis: JenisBisnis.bisnis,
    deskripsi:
      'Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. \n It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.'
  ),
];

class IdeBisnisPage extends StatefulWidget {
  const IdeBisnisPage({super.key});

  @override
  State<IdeBisnisPage> createState() => _IdeBisnisPageState();
}

class _IdeBisnisPageState extends State<IdeBisnisPage> {
  int _selectedIndex = 0; // 0: Semua, 1: Teknologi, 2: Bisnis

  List<IdeBisnisData> get _filteredData {
    switch (_selectedIndex) {
      case 1:
        return _dummyData
            .where((e) => e.jenis == JenisBisnis.teknologi)
            .toList();
      case 2:
        return _dummyData
            .where((e) => e.jenis == JenisBisnis.bisnis)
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
        title: 'Ide Bisnis',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/pertanyaan.png'),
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
                        icon: Icons.computer_outlined,
                        label: 'Teknologi',
                      ),
                      NavItem(
                        icon: Icons.book_online_outlined,
                        label: 'Bisnis',
                      ),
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
                                        DetailBisnisPage(data: item),
                                    ),
                                  );
                                },
                                  title: item.nama,
                                  subtitle: '',
                                  showSubtitleBelow: false,
                                  keteranganInfoList: [
                                    InfoItem(
                                      icon: Icons.info_outline,
                                      keterangan: item.keterangan,
                                      showBadge: false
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
