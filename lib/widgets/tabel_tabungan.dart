// widgets/currency_section.dart
import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class InfoTabungan {
  final String text;
  final String angka;

  InfoTabungan({
    required this.text,
    required this.angka,
  });
}

class TabelTabungan extends StatelessWidget {
  final List<InfoTabungan>  informasi;
  final String header;

  const TabelTabungan({
    super.key,
    required this.informasi,
    this.header = 'Informasi Tabungan',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Informasi Tabungan',
                      style: AppTextStyle.subCV,
                      textAlign: TextAlign.left,
                    ),
                  ),
                ],
              ),
            ),
            // Border hanya di bawah header
            const Divider(
              height: 1, 
              color: AppColors.purple,
            ),
          ],
        ),
        
        
        ...informasi.map((informasi) {
          return Column(
            children: [
              _buildInformasiRow(
                informasi.text,
                informasi.angka
              ),
              const Divider(
              height: 2, 
              color: AppColors.purple,
            ),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildInformasiRow(
    String text,
    String angka,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: AppTextStyle.texttabel,
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
          
          Expanded(
            flex: 2,
            child: Text(
              angka,
              style: AppTextStyle.texttabel,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}