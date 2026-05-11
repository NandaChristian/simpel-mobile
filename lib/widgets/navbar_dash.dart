import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simpel/pages/login/awal_login_page.dart';
import 'package:simpel/pages/notifikasi_page.dart';
import '../core/theme/colors.dart';
import '../core/theme/text_style.dart';

class AppNavbarDash extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  // Control icon
  final bool showBack;
  final bool showNotification;
  final bool showLogout;
  final double iconSize;

  // Custom title style
  final TextStyle? titleStyle;

  const AppNavbarDash({
    super.key,
    required this.title,
    this.showBack = false,
    this.showNotification = true,
    this.showLogout = true,
    this.titleStyle,
    this.iconSize = 24,
  });

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token'); // hapus token

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const AwalLoginPage()),
        (route) => false, 
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20
      ),
      child: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
      
        leading: showBack
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                color: AppColors.primary,
                onPressed: () => Navigator.pop(context),
              )
            : null,
      
        title: Text(title, style: titleStyle ?? AppTextStyle.titleLogoDash),
      
        actions: [
          if (showNotification)
            IconButton(
              icon: const Icon(Icons.notifications_none_outlined),
              color: AppColors.primary,
              iconSize: iconSize,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotifikasiPage()),
                );
              },
            ),
            
          if (showLogout)
            IconButton(
              icon: const Icon(Icons.logout),
              color: AppColors.primary,
              iconSize: iconSize,
              onPressed: () => _logout(context),
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
