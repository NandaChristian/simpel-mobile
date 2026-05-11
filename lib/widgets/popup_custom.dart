import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';

class PopupCustom extends StatelessWidget {
  final Color iconColor;
  final String title;
  final String? message; // nullable
  final String buttonText;
  final VoidCallback onPressed;
  final bool showCloseButton;

  const PopupCustom({
    super.key,
    required this.title,
    this.message,
    required this.onPressed,
    this.iconColor = AppColors.primary,
    this.buttonText = 'Oke',
    this.showCloseButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [

          if (showCloseButton)
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    'assets/images/centang.png', 
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 16),

                /// Title
                Text(
                  title,
                  style: AppTextStyle.titlePopup,
                  textAlign: TextAlign.center,
                ),

                /// Message (Optional)
                if (message != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    message!,
                    style: const TextStyle(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],

                const SizedBox(height: 24),

                /// Button
                AppButton(
                  text: 'Oke', 
                  mode: AppButtonMode.fullWidthNoIcon,
                  height: 40,
                  onPressed: onPressed,  
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper function
void showPopupCustom({
  required BuildContext context,
  required String title,
  String? message,
  Color iconColor = AppColors.primary,
  String buttonText = 'Oke',
  bool showCloseButton = false,
  VoidCallback? onButtonPressed,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return PopupCustom(
        title: title,
        message: message,
        iconColor: iconColor,
        buttonText: buttonText,
        showCloseButton: showCloseButton,
        onPressed: onButtonPressed ?? () {
          Navigator.pop(dialogContext);
          if (onButtonPressed != null) {
            onButtonPressed();
          }
        },
      );
    },
  );
}
