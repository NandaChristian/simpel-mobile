import 'package:flutter/material.dart';

class LogoHalaman extends StatelessWidget {
  final String imagePath;  
 

  const LogoHalaman({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            width: 120.0,
            height: 120.0,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
