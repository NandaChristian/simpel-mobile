import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/dashboard_page.dart';
import 'package:simpel/pages/login/reset_password_page.dart';
import 'package:simpel/widgets/footer.dart';
import 'package:simpel/widgets/login_logo.dart';
import 'package:simpel/widgets/popup_custom.dart';
import '../../widgets/app_button.dart';
import '../../widgets/input_custom.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  // Akun Dummy
  final String dummyEmail = 'admin@gmail.com';
  final String dummyPassword = '123456';

  Future<void> _handleLogin() async {
    debugPrint('=== MULAI SAVE TOKEN ===');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', 'dummy_token');

    final check = prefs.getString('token');
    debugPrint('=== TOKEN TERSIMPAN: "$check" ===');

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
        (route) => false,
      );
    }
  }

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
            mainAxisAlignment: MainAxisAlignment.center,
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
                    /// Email
                    InputCustom(
                      label: 'Alamat Email',
                      name: 'email',
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'Email wajib diisi',
                        ),
                        FormBuilderValidators.email(
                          errorText: 'Format email tidak valid',
                        ),
                      ]),
                    ),

                    /// Password
                    InputCustom(
                      label: 'Kata Sandi',
                      name: 'password',
                      isPassword: true,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'Password wajib diisi',
                        ),
                        FormBuilderValidators.minLength(
                          6,
                          errorText: 'Minimal 6 karakter',
                        ),
                      ]),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),

              /// Button Login
              AppButton(
                text: 'Masuk',
                mode: AppButtonMode.fullWidthNoIcon,
                height: 40,
                fontSize: 14,
                onPressed: () {
                  // Validasi Form
                  if (_formKey.currentState!.saveAndValidate()) {
                    final data = _formKey.currentState!.value;

                    final email = data['email'];
                    final password = data['password'];

                    // Cek akun dummy
                    if (email == dummyEmail && password == dummyPassword) {
                      // Login berhasil
                      showPopupCustom(
                        context: context,
                        title: 'Anda berhasil masuk',
                        onButtonPressed: () {
                          _handleLogin();
                        },
                      );
                    } else {
                      // Login gagal
                      showPopupCustom(
                        context: context,
                        title: 'Email atau password salah',
                        onButtonPressed: () {
                          Navigator.pop(context);
                        },
                      );
                    }
                  }
                },
              ),

              const SizedBox(height: 25),

              /// Forgot Password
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
                    'Lupa Password?',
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
