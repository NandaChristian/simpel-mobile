import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/bullet_text.dart';


enum CardImageLayout {
  titleOnly,  //untuk 1 text  
  profileCard,  //untuk 4 text 
  titleWithSub,  //untuk 2 text
}

// Class helper untuk info item
class InfoItemDetail {
  final IconData icon;
  final String keterangan;
  final bool showCopyIcon;
  final String? textToCopy; 

  InfoItemDetail({
    required this.icon, 
    required this.keterangan,
    this.showCopyIcon = false,
    this.textToCopy,
  });
}

void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Disalin: $text'),
        duration: Duration(seconds: 2),
      ),
    );
  }

class PoinDetail {
  final String? titleInfo;
  final String? subtitleInfo;
  final List<String>? bulletPoints;
  final List<String>? appButton;

  PoinDetail({this.titleInfo, this.subtitleInfo, this.bulletPoints, this.appButton});
}

class InfoDetail extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? text1; //pojok kanan atas
  final String? text2; //pojok kiri bawah
  final String? text3; //pojok kanan bawah
  final CardImageLayout cardLayout;
  final List<InfoItemDetail> keteranganInfoList;
  final List<PoinDetail> poinDetailList;
  final String imagePath;
  final VoidCallback? onTap;

  const InfoDetail({
    super.key,
    required this.title,
    this.subtitle,
    this.text1,
    this.text2,
    this.text3,
    this.cardLayout = CardImageLayout.titleOnly,
    required this.keteranganInfoList,
    required this.poinDetailList,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image section with overlay
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                width: 345,
                height: 77,
                fit: BoxFit.cover,
              ),
            ),

            // Overlay 
            Container(
              width: 345,
              height: 77,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // Layout: 1 text
            if (cardLayout == CardImageLayout.titleOnly)
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(title, style: AppTextStyle.titleInfo),
                  ),
                ),
              ),

            // Layout: 4 text
            if (cardLayout == CardImageLayout.profileCard) ...[
              Positioned(
                top: 12, left: 16,
                child: Text(title, style: AppTextStyle.titleInfo),
              ),
              if (text1 != null)
                Positioned(
                  top: 12, right: 16,
                  child: Text(text1!, style: AppTextStyle.keteranganText3),
                ),
              if (text2 != null)
                Positioned(
                  bottom: 12, left: 16,
                  child: Text(text2!, style: AppTextStyle.keteranganText3),
                ),
              if (text3 != null)
                Positioned(
                  bottom: 12, right: 16,
                  child: Text(text3!, style: AppTextStyle.keteranganText3),
                ),
            ],

            // Layout: 2 text
            if (cardLayout == CardImageLayout.titleWithSub)
              Positioned(
                top: 10, left: 16, right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyle.titleInfo),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle!, style: AppTextStyle.subtitleKeterangan),
                    ],
                  ],
                ),
              ),
          ],
        ),

        // Info section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
          child: Column(
            children: [
              // Loop untuk menampilkan semua info
              ...keteranganInfoList
                  .map(
                    (info) => Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.purple,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              info.icon,
                              size: 20,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          info.keterangan,
                                          style: AppTextStyle.textInfo,   
                                        ),
                                      ),
                                      if (info.showCopyIcon)
                                      InkWell(
                                        onTap: () => _copyToClipboard(
                                          context,
                                          info.textToCopy ?? info.keterangan,
                                        ),
                                        child: Container(
                                          padding: EdgeInsets.all(8),
                                          child: Icon(
                                            Icons.copy,
                                            size: 20,
                                            color: AppColors.darkGray,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),

              const SizedBox(height: 15),

              ...poinDetailList
                  .map(
                    (poin) => Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (poin.titleInfo != null) ...[
                              Text(poin.titleInfo!, style: AppTextStyle.text),
                            ],
                            SizedBox(height: 4),
                            if (poin.subtitleInfo != null) ...[
                              Text(
                                poin.subtitleInfo!,
                                style: AppTextStyle.keteranganText,
                              ),
                            ],
                            SizedBox(height: 4),
                            if (poin.bulletPoints != null &&
                                poin.bulletPoints!.isNotEmpty) ...[
                              ...poin.bulletPoints!.map(
                                (bulletText) => BulletText(text: bulletText),
                              ),
                            ],

                            if (poin.appButton != null &&
                                poin.appButton!.isNotEmpty) ...[
                              ...poin.appButton!.map(
                                (buttonText) => AppButton(text: buttonText, onPressed: () {}, height: 40, mode: AppButtonMode.fullWidthNoIcon,)
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ],
          ),
        ),
      ],
    );
  }
}
