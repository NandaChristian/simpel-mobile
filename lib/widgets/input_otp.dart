import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class InputOtp extends StatefulWidget {
  final Function(String)? onCompleted;
  final Function(String)? onChanged;

  const InputOtp({super.key, this.onCompleted, this.onChanged});

  @override
  State<InputOtp> createState() => _InputOtpState();
}

class _InputOtpState extends State<InputOtp> {
  final TextEditingController _pinController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Default theme untuk setiap pin box
    final defaultPinTheme = PinTheme(
      width: 45,
      height: 55,
      textStyle: const TextStyle(
        fontSize: 18,
        color: Color(0xFF1E3A8A), // Warna biru untuk angka
        fontWeight: FontWeight.w500,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.grey, // Border abu-abu muda
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    // Theme ketika focus/active
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(
          color: AppColors.primary, // Border biru saat focus
          width: 2,
        ),
      ),
    );

    // Theme ketika sudah diisi
    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(
          color: AppColors.primary, // Border biru
          width: 1.5,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Kode OTP', style: AppTextStyle.labelForm),
        const SizedBox(height: 12),
        Pinput(
          controller: _pinController,
          focusNode: _focusNode,
          length: 6,
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: focusedPinTheme,
          submittedPinTheme: submittedPinTheme,
          showCursor: true,
          cursor: Container(
            width: 2,
            height: 20,
            color: const Color(0xFF3B82F6),
          ),
          onChanged: (value) {
            if (widget.onChanged != null) {
              widget.onChanged!(value);
            }
          },
          onCompleted: (pin) {
            if (widget.onCompleted != null) {
              widget.onCompleted!(pin);
            }
          },
        ),
      ],
    );
  }
}
