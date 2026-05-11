import 'package:flutter/material.dart';
import 'package:simpel/core/theme/text_style.dart';


class DataBio extends StatelessWidget {
  final String title;
  final String subtitle;
  final String ket;
  final ImageProvider image;

  const DataBio({
    super.key,
    required this.title,
    required this.subtitle,
    required this.ket,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Text Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: image,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyle.namaBio),
                      const SizedBox(height: 2),
                      Text(subtitle, style: AppTextStyle.subBio),
                      Text(ket, style: AppTextStyle.subBio),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
