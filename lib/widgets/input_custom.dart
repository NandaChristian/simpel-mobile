import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import '../core/theme/colors.dart';
import '../core/theme/text_style.dart';

class InputCustom extends StatefulWidget {
  final String label;
  final String name;
  final bool isPassword;
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;
  final String? Function(String?)? validator;

  const InputCustom({
    super.key,
    required this.label,
    required this.name,
    this.isPassword = false,
    this.controller,
    this.onChanged,
    this.validator,
  });

  @override
  State<InputCustom> createState() => _InputCustomState();
}

class _InputCustomState extends State<InputCustom> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Text(widget.label, style: AppTextStyle.labelForm),

        const SizedBox(height: 6),

        /// Input
        FormBuilderTextField(
          name: widget.name,
          controller: widget.controller,
          onChanged: widget.onChanged,
          obscureText: widget.isPassword ? _obscurePassword : false,

          decoration: InputDecoration(
            hintText: 'Ketik disini',

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),

            /// Border Normal
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.grey),
            ),

            /// Border Focus
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),

            /// Border Error
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.red),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),

            errorStyle: const TextStyle(fontSize: 11),

            /// Icon Mata Password
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: AppColors.primary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  )
                : null,
          ),

          validator: (value) {
            if (value == null || value.isEmpty) {
              return '${widget.label} wajib diisi';
            }
            return null;
          },
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
