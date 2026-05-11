import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/login/login_page.dart';
import 'package:simpel/pages/login/reset_password_page.dart';
import 'package:simpel/widgets/footer.dart';
import 'package:simpel/widgets/login_logo.dart';
import 'package:simpel/widgets/popup_custom.dart';
import '../../widgets/app_button.dart';
import '../../widgets/input_custom.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';

class EditResetPage extends StatefulWidget {
  const EditResetPage({super.key});

  @override
  State<EditResetPage> createState() => _EditResetPageState();
}

class _EditResetPageState extends State<EditResetPage> {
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
                    InputCustom(
                      label: 'Kata Sandi Lama',
                      name: 'password',
                      isPassword: true,
                    ),
          
                    InputCustom(
                      label: 'Kata Sandi Baru',
                      name: 'password',
                      isPassword: true,
                    ),
          
                    InputCustom(
                      label: 'Konfirmasi Kata Sandi Baru',
                      name: 'password',
                      isPassword: true,
                    ),
          
                    const SizedBox(height: 10),
                  ],
                ),
              ),
          
              AppButton(
                text: 'Ganti Kata Sandi',
                mode: AppButtonMode.fullWidthNoIcon,
                fontSize: 14,
                height: 40,
                onPressed: () {
                  showPopupCustom(
                    context: context,
                    title: 'Ganti Kata Sandi',
                    message: 'Pergantian kata sandi telah berhasil.',
                    onButtonPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                  );
                },
              ),
          
              const SizedBox(height: 25),
          
              // Forgot Password
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResetPasswordPage(),
                    ),
                  );
                },
                child: Center(
                  child: Text(
                    'Lupa Kata Sandi',
                    style: AppTextStyle.keteranganText,
                  ),
                ),
              ),
          
              const SizedBox(height: 100),
          
              Footer(title: 'PT. BPR AKARINDO TECH'),
            ],
          ),
        ),
      ),
    );
  }
}
