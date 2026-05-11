import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/konsultasi.dart';
import 'package:simpel/widgets/navbar_dash.dart'; 

class Konsultasi1Page extends StatefulWidget {
  const Konsultasi1Page({super.key});

  @override
  State<Konsultasi1Page> createState() => _Konsultasi1PageState();
}

class _Konsultasi1PageState extends State<Konsultasi1Page> {
  bool _isCallActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppNavbarDash(
        title: 'Konsultasi',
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
              child: Konsultasi(
                imagePath: 'assets/images/foto2.png',
                callerImagePath: 'assets/images/foto.png',
                subtitle: '00:05:30',
                width: 345,
                height: 507,
                showSubtitle: _isCallActive,     // timer muncul saat call aktif
                showCallerImage: _isCallActive,  // gambar hijab muncul saat call aktif
                isCallActive: _isCallActive,     // tombol hijau/merah
                onPressed: () {
                  setState(() {
                    _isCallActive = !_isCallActive; // 
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}