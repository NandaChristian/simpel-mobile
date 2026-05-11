import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/navbar_dash.dart';

class BeriMasukkanPage extends StatefulWidget {
  const BeriMasukkanPage({super.key});

  @override
  State<BeriMasukkanPage> createState() => _BeriMasukkanPageState();
}

class _BeriMasukkanPageState extends State<BeriMasukkanPage> {
  int _rating = 0;
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Beri Masukkan',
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
                  Text(
                    'Rating Anda',
                    style: AppTextStyle.subtitle,
                  ),
                  const SizedBox(height: 12),

                  // Bintang
                  Row(
                    children: List.generate(5, (i) {
                      return GestureDetector(
                        onTap: () => setState(() => _rating = i + 1),
                        child: Icon(
                          i < _rating ? Icons.star : Icons.star_border,
                          color: AppColors.purple,
                          size: 36,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),

                  // Input ulasan
                  TextField(
                    controller: _controller,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Ketik disini',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tombol kirim
                  AppButton(
                    text: 'Kirim Rating',
                    onPressed: () {},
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