import 'package:flutter/material.dart';

class LoginLogo extends StatelessWidget {
  final String leftImage;   // gambar kiri
  final String rightImage;  // gambar kanan
  final double leftSize;
  final double rightSize;

  const LoginLogo({
    super.key,
    required this.leftImage,
    required this.rightImage,
    this.leftSize = 80,
    this.rightSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          /// Gambar Kiri
          Image.asset(
            leftImage,
            width: leftSize,
            height: leftSize,
            fit: BoxFit.contain,
          ),

          /// Gambar Kanan
          Image.asset(
            rightImage,
            width: rightSize,
            height: rightSize,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
