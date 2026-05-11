import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/kartuTabungan/cek_mutasi_page.dart';


class SaldoCard extends StatefulWidget {
  final String rekening;
  final String saldo;
  final VoidCallback? onTap;

  const SaldoCard({
    super.key,
    required this.rekening,
    required this.saldo,
    this.onTap,

  });

  @override
  State<SaldoCard> createState() => _SaldoCardState();
}

class _SaldoCardState extends State<SaldoCard> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      width: 345,
      height: 181,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: widget.onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Background Image
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/card.png', 
                  width: 309,
                  height: 181,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            Positioned(
              top: -20,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  'assets/images/topi-wisuda.png',
                  width: 98,
                  height: 40,
                ),
              ),
            ),
            Positioned(
              bottom: -12,
              left: -38,
              child: Image.asset(
                'assets/images/matematika.png',
                width: 80,
                height: 98,
              ),
            ),
            Positioned(
              bottom: -10,
              right: -35,
              child: Image.asset(
                'assets/images/atk.png',
                width: 55,
                height: 65,
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                  Row(
                    children: [
                      const Text(
                        'Simpanan Pelajar (SIMPEL)',
                        style: AppTextStyle.titleCardTab,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
          
                  // Rekening and Saldo Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rekening section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Rekening',
                            style: AppTextStyle.subKartu
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                widget.rekening,
                                style: AppTextStyle.ketKartu
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  Clipboard.setData(ClipboardData(text: widget.rekening));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Rekening disalin'),
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                                child: Icon(
                                  Icons.copy,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      
                      // Saldo section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Saldo Aktif',
                            style: AppTextStyle.subKartu,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                _isVisible ? widget.saldo : '••••••••',
                                style: AppTextStyle.ketKartu
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isVisible = !_isVisible;
                                  });
                                },
                                child: Icon(
                                  _isVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
          
                  const SizedBox(height: 16),
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (context) => const CekMutasiPage())
                          );
                        },
                        child: Row(
                          children: [
                            Text(
                            'Cek Mutasi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.white,
                              
                            ),
                            ),
                          ],
                        ),
                      ),
                      
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                              'Suku Bunga (SB): 2.0%',
                              style: AppTextStyle.keteranganText3
                            ),
                            SizedBox(height: 2),
                            Text(
                              _isVisible ? 'Rp3.000,-' : '••••••••',
                              style: AppTextStyle.ketKartu
                            ),
                        ],
                      ),
                    ],
                  ),
                  
                  // Pencil decoration
                 
                ],
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}