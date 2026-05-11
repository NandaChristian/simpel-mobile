import 'package:flutter/material.dart';
import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/pin.dart';


class PinPopup extends StatefulWidget {
  final Widget? targetPage; 
  final Function(String)? onPinVerified; 

  const PinPopup({
    super.key,
    this.targetPage,
    this.onPinVerified,
  });

  @override
  State<PinPopup> createState() => _PinPopupState();
}

void showPinPopup(
  BuildContext context, {
  Widget? targetPage,
  Function(String)? onPinVerified,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: true,
    enableDrag: true,
    builder: (context) => PinPopup(
      targetPage: targetPage,
      onPinVerified: onPinVerified,
    ),
  );
}

class _PinPopupState extends State<PinPopup>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  final GlobalKey<_PinPopupState> _pinInputKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onBiometricPressed() async {
  }

  void _verifyPin(String pin) async {
    // Simulasi verifikasi PIN
    if (pin == '123456') {
      // PIN benar
      if (mounted) {
        if (widget.onPinVerified != null) {
          widget.onPinVerified!(pin);
        } 
        else if (widget.targetPage != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => widget.targetPage!),
          );
        } 
       
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('PIN yang Anda masukkan salah'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
        
      }
    }
  }

  void _onForgotPin() async {
    final result = await showConfirmationDialog(
      context: context,
      title: 'Lupa PIN?',
      message: 'Pilih metode untuk mengatur ulang PIN Anda:',
      actions: [
        const AlertDialogAction(
          key: 'email',
          label: 'Kirim ke Email',
        ),
        const AlertDialogAction(
          key: 'sms',
          label: 'Kirim SMS',
        ),
        const AlertDialogAction(
          key: 'security',
          label: 'Pertanyaan Keamanan',
        ),
      ],
    );

    if (result != null) {
      await showOkAlertDialog(
        context: context,
        title: 'Reset PIN',
        message: 'Link reset PIN telah dikirim melalui $result',
        okLabel: 'Mengerti',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
          mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A9FFF),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          
              const SizedBox(height: 20),
          
              // Logo
              Text(
                'Simpel',
                style: AppTextStyle.titleLogo,
              ),
          
              const SizedBox(height: 20),
          
              Image.asset('assets/images/sign.png'),
          
              const SizedBox(height: 15),
          
              Pin(
                key: _pinInputKey,
                pinLength: 6,
                onPinComplete: _verifyPin,
                onBiometricPressed: _onBiometricPressed,
                onForgotPin: _onForgotPin,
                title: 'Masukkan PIN Anda',
                showBiometric: true,
                showForgotPin: true,
                autoVerify: true,
              ),
          
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}