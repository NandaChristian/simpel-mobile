import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';


class InfoKartutab extends StatelessWidget {
  final String rekening;
  final String saldo;
  final String nama;
  final String perusahaan;
  final VoidCallback? onTap;

  const InfoKartutab({
    super.key,
    required this.rekening,
    required this.saldo,
    required this.nama,
    required this.perusahaan,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(10),
        width: 345,
        height: 275,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset(
                  'assets/images/card.png', 
                  fit: BoxFit.cover,
                ),
              ),
              
              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title with graduation cap image
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Informasi Kartu Tabungan',
                              style: AppTextStyle.titleCardTab,
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Total Saldo',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              saldo,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white
                              ),
                            ),
                          
                            const SizedBox(height: 15),
                          ]
                        ),
                          
                      ],
                    ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              perusahaan,
                              style: AppTextStyle.subtitleCardTab,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              rekening,
                              style:AppTextStyle.keteranganText3,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              nama,
                              style: AppTextStyle.namaTab,
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(
                          height: 2,
                          color: AppColors.white,
                        ),
                        const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          saldo,
                          style: AppTextStyle.keteranganText3,
                        ),
                        GestureDetector(
                          onTap: onTap,
                          child: Text(
                            'Riwayat Aktivitas',
                            style: AppTextStyle.subtitleKeterangan,
                          ),
                        )
                      ],
                    ),
                                        
                    // Pencil decoration
                   
                  ],
                ),
              ),
             
            ],
          ),
        ),
      ),
    );
  }
}