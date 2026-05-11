import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/dashboard_page.dart';
import 'package:simpel/pages/login/login_page.dart';
import 'package:simpel/widgets/pin_popup.dart';
import '../../widgets/app_button.dart';

class AwalLoginPage extends StatelessWidget {
  const AwalLoginPage({super.key});

  Future<bool> _cekSudahLogin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

       debugPrint('=== CEK TOKEN: "$token" ===');
      return token != null && token.isNotEmpty;
    } catch (e) {
      debugPrint('=== ERROR CEK TOKEN: $e ===');
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: Image.asset(
                  'assets/images/logo-login.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 24),
              const Text('Selamat Datang di', style: AppTextStyle.text),

              const SizedBox(height: 8),
              Text('Simpel', style: AppTextStyle.titleLogo),
              const SizedBox(height: 16),
              const Text(
                'Gerakan pelajar menabung untuk perencanaan keuangan yang lebih baik.',
                style: AppTextStyle.keteranganText,
              ),
              const SizedBox(height: 25),
              AppButton(
                text: 'Masuk',
                mode: AppButtonMode.fullWidthWithIcon,
                fontSize: 20,
                height: 50,
                onPressed: () async {
                  final sudahLogin = await _cekSudahLogin();
                   debugPrint('=== SUDAH LOGIN: $sudahLogin ===');

                  if (!context.mounted) return;

                  if (sudahLogin) {
                    // Sudah pernah login → tampilkan PIN
                    showPinPopup(
                      context,
                      targetPage: const DashboardPage(),
                    );
                  } else {
                    // Belum pernah login → ke halaman email+password
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  }
                },
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
