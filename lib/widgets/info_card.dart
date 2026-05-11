import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

// Class helper untuk info item
class InfoItem {
  final IconData icon;
  final String keterangan;
  
  
  final String? badgeText;
  final bool showBadge;
 
  final bool showCopyIcon;
  final String? textToCopy; 
 
  final bool showButton;
  final String? buttonText;
  final String? phoneNumber; 
  final bool enableButton; 

  InfoItem({
    required this.icon,
    required this.keterangan,
    this.badgeText,
    this.showBadge = false,
    this.showCopyIcon = false,
    this.textToCopy,
    this.showButton = false,
    this.buttonText,
    this.phoneNumber,
    this.enableButton = true, 
  });
}

class InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<InfoItem> keteranganInfoList; 
  final String imagePath;
  final VoidCallback? onTap;

  final String? topRightText;        
  final String? bottomLeftText;   
  final String? bottomRightText;  
  final bool showSubtitleBelow; 

  const InfoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.keteranganInfoList,
    required this.imagePath,
    this.onTap,
    this.topRightText,
    this.bottomLeftText,
    this.bottomRightText,
    this.showSubtitleBelow = false,
  });

  // Function untuk copy text
  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Disalin: $text'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Function untuk launch telepon
  Future<void> _launchPhone(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 345,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, 
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    imagePath,
                    width: 400,
                    height: 200,
                    fit: BoxFit.cover
                  ),
                ),
                // Dark overlay
                Container(
                  width: 400,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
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
                // Title and subtitle on image
                if (showSubtitleBelow)
                Positioned(
                  top: 24,
                  left: 24,
                  right: 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyle.titleInfo,
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: AppTextStyle.subtitleKeterangan,
                      ),
                    ],
                  ),
                ),

                if (!showSubtitleBelow) ...[
                  Positioned(
                    top: 24,
                    left: 24,
                    right: 24,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: AppTextStyle.titleInfo),
                        if (topRightText != null)
                          Text(topRightText!, style: AppTextStyle.subtitleKeterangan),
                      ],
                    ),
                  ),
                  
                  Positioned(
                    bottom: 24,
                    left: 24,
                    right: 24,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (bottomLeftText != null)
                          Text(bottomLeftText!, style: AppTextStyle.subtitleKeterangan),
                        if (bottomRightText != null)
                          Text(bottomRightText!, style: AppTextStyle.subtitleKeterangan),
                      ],
                    ),
                  ),
                ]
              ],
            ),

            // Info section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Loop untuk menampilkan semua info
                  ...keteranganInfoList.asMap().entries.map((entry) {
                    final index = entry.key;
                    final info = entry.value;
                    final isLast = index == keteranganInfoList.length - 1;
                    
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: isLast ? 0 : 8,  
                      ),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          info.keterangan,
                                          style: AppTextStyle.subtitleKeterangan,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 4,
                                        ),
                                      ),
                                       // Auto-detect: Copy Icon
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
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Row(
                                  children: [
                                    if (info.showBadge && info.badgeText != null)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      child: Text(
                                        info.badgeText!,
                                        style: AppTextStyle.subtitleKeterangan.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                        
                                    if (info.showButton && info.phoneNumber != null)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: InkWell(
                                          onTap: info.enableButton 
                                              ? () => _launchPhone(info.phoneNumber!)
                                              : null, // null = ga bisa diklik
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: info.enableButton 
                                                  ? Colors.green 
                                                  : Colors.grey.withOpacity(0.5),
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  info.buttonText ?? 'Telepon',
                                                  style: TextStyle(
                                                    color: AppColors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Icon(
                                                  Icons.arrow_forward,
                                                  size: 20,
                                                  color: AppColors.white,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                )


                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}