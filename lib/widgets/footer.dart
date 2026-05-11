import 'package:flutter/material.dart';
import '../core/theme/text_style.dart';

class Footer extends StatelessWidget {
  final String title;
  

  const Footer({
    super.key,
    required this.title,
    
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            title,
            style: AppTextStyle.textFooter,
          ),
        ],
      ),
    );
  }
}
