import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/data_bio.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import 'package:simpel/widgets/popup_custom.dart';

class EditProfilPage extends StatelessWidget {
  const EditProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Edit Profil',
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
                  DataBio(
                    title: 'Afrizal Maulana Sulton',
                    subtitle: '7899996721',
                    ket: 'afrizal24@gmail.com',
                    image: AssetImage('assets/images/foto.png'),
                  ),
                  const SizedBox(height: 20),
                  InputCustom(label: 'Nama Lengkap', name: 'name'),
                  InputCustom(
                    label: 'Password Saat Ini',
                    name: 'name',
                    isPassword: true,
                  ),
                  InputCustom(
                    label: 'Password Baru',
                    name: 'name',
                    isPassword: true,
                  ),
                  InputCustom(
                    label: 'Konfirmasi Password Baru',
                    name: 'name',
                    isPassword: true,
                  ),
                  InputCustom(
                    label: 'PIN Saat Ini',
                    name: 'name',
                    isPassword: true,
                  ),
                  InputCustom(
                    label: 'PIN Baru',
                    name: 'name',
                    isPassword: true,
                  ),
                  InputCustom(
                    label: 'Konfirmasi PIN Baru',
                    name: 'name',
                    isPassword: true,
                  ),

                  AppButton(
                    text: 'Perbarui Profil',
                    onPressed: () {
                      showPopupCustom(
                        context: context,
                        title: 'Edit Profil',
                        message: 'Edit profil telah berhasil!',
                        onButtonPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      );
                    },
                    height: 40,
                    mode: AppButtonMode.fullWidthNoIcon,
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
