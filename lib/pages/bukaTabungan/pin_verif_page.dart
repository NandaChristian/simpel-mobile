import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/bukaTabungan/berhasil_tabungan_page.dart';
import '../../widgets/pin.dart';
import '../../widgets/navbar_dash.dart';

class PinVerifPage extends StatelessWidget {
  const PinVerifPage({super.key});

  // PIN yang benar (bisa diganti dari API / SharedPreferences / provider)
  static const String _correctPin = '123456';

  void _handlePinComplete(BuildContext context, String pin) {
    if (pin == _correctPin) {
      // PIN benar → navigasi ke halaman berhasil
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BerhasilTabunganPage()),
      );
    } else {
      // PIN salah → tampilkan snackbar / error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PIN salah, coba lagi.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'PIN Tabungan',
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
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      'Masukkan PIN Anda',
                      style: AppTextStyle.subtitle,
                    ),
                    const SizedBox(height: 16),
                  Pin(
                    pinLength: 6,
                    autoVerify: true,
                    showBiometric: true,
                    showForgotPin: true,
                    onPinComplete: (pin) => _handlePinComplete(context, pin),
                  ),
                  ],
                ),
              ),
            ),
          ),
          
        ],
      ),
    );
  }
}
