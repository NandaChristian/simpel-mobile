import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import '../../widgets/input_otp.dart';
import '../../core/theme/text_style.dart';
import '../../widgets/login_logo.dart';
import '../../widgets/footer.dart';
import '../../widgets/app_button.dart';
import 'edit_reset_page.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  String otpCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 50,
            right: 50,
            top: 50,
            bottom: MediaQuery.of(context).viewInsets.bottom + 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              InkWell(
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.purple2,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back_outlined,
                    color: AppColors.white,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(height: 15),
          
              /// Logo
              const LoginLogo(
                leftImage: 'assets/images/sign.png',
                rightImage: 'assets/images/vektor.png',
              ),
          
              const SizedBox(height: 24),
          
              /// Title
              Text('Simpel', style: AppTextStyle.titleLogo),
          
              const SizedBox(height: 25),
          
              // OTP Input Widget
              InputOtp(
                onChanged: (value) {
                  setState(() {
                    otpCode = value;
                  });
                  print('OTP Changed: $value');
                },
                onCompleted: (pin) {
                  setState(() {
                    otpCode = pin;
                  });
                  print('OTP Completed: $pin');
          
                  _verifyOTP(pin);
                },
              ),
          
              const SizedBox(height: 25),
          
              AppButton(
                text: 'Kirim OTP',
                mode: AppButtonMode.fullWidthNoIcon,
                height: 40,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EditResetPage()),
                  );
                },
              ),
          
              const SizedBox(height: 24),
              // Resend OTP
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: const Text(
                      'Tidak mendapatkan kode? ',
                      style: AppTextStyle.keteranganText,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Kirim ulang OTP
                      _resendOTP();
                    },
                    child: const Text(
                      'Kirim ulang dalam 40 detik',
                      style: AppTextStyle.otpKet,
                    ),
                  ),
                ],
              ),
          
              const SizedBox(height: 100),
          
              Footer(title: 'PT. BPR AKARINDO TECH'),
            ],
          ),
        ),
      ),
    );
  }

  void _verifyOTP(String pin) {
    // Implementasi verifikasi OTP
    print('Verifying OTP: $pin');

    // Contoh: Show loading atau kirim ke API
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('OTP Terverifikasi'),
        content: Text('Kode OTP Anda: $pin'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _resendOTP() {
    // Implementasi kirim ulang OTP
    print('Resending OTP...');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Kode OTP telah dikirim ulang'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
