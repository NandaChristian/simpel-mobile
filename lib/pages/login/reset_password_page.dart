import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/login/otp_page.dart';
import 'package:simpel/widgets/footer.dart';
import 'package:simpel/widgets/login_logo.dart';
import 'package:simpel/widgets/popup_custom.dart';
import '../../widgets/app_button.dart';
import '../../widgets/input_custom.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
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
                onTap: () {
                  Navigator.pop(context);
                },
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
          
              /// Form
              FormBuilder(
                key: _formKey,
                child: Column(
                  children: [
                    InputCustom(label: 'Alamat Email', name: 'email'),
          
                    const SizedBox(height: 10),
                  ],
                ),
              ),
          
              AppButton(
                text: 'Reset Kata Sandi',
                mode: AppButtonMode.fullWidthNoIcon,
                fontSize: 14,
                height: 40,
                onPressed: () {
                  // Menampilkan popup ketika tombol Masuk diklik
                  showPopupCustom(
                    context: context,
                    title: 'Permintaan Reset Kata Sandi',
                    message:
                        'Permintaan reset password telah terkirim. Periksa email anda untuk melihat kode OTP. Cek juga pada kategori spam ataupun promosi.',
                    onButtonPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const OtpPage()),
                      );
                    },
                  );
                },
              ),
          
              const SizedBox(height: 25),
          
              /// Forgot Password
              Center(child: Text('Batal', style: AppTextStyle.keteranganText)),

              const SizedBox(height: 100),
              Footer(title: 'PT. BPR AKARINDO TECH'),
            ],
          ),
        ),
      ),
    );
  }
}
