import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/profil/beri_masukkan_page.dart';
import 'package:simpel/pages/profil/chat_admin_page.dart';
import 'package:simpel/pages/profil/edit_profil_page.dart';
import 'package:simpel/pages/profil/lokasi_bank_page.dart';
import 'package:simpel/pages/profil/pusat_bantuan_page.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import 'package:simpel/widgets/bio.dart';

import '../../../widgets/navbar_dash.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Profil Akun',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/orang.png'),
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
              child: Bio(
                image: AssetImage('assets/images/foto.png'),
                title: 'Afrizal Maulana Sulton',
                subtitle: '7899996721',
                ket: 'afrizal24@gmail.com',
                profileList: [
                  ListProfile(
                    subtitle: 'Keamanan Akun & Profil',
                    iconSet: Icons.chevron_right_outlined,
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const EditProfilPage())
                      );
                    },
                  ),
                  ListProfile(
                    subtitle: 'Pusat Bantuan',
                    iconSet: Icons.chevron_right_outlined,
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const PusatBantuanPage())
                      );
                    },
                  ),
                  ListProfile(
                    subtitle: 'Chat Dengan Admin',
                    iconSet: Icons.chevron_right_outlined,
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const ChatAdminPage())
                      );
                    },
                  ),
                  ListProfile(
                    subtitle: 'Beri Masukkan',
                    iconSet: Icons.chevron_right_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BeriMasukkanPage(),
                        ),
                      );
                    },
                  ),
                  ListProfile(
                    subtitle: 'Lokasi Bank',
                    iconSet: Icons.chevron_right_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LokasiBankPage(),
                        ),
                      );
                    },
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
