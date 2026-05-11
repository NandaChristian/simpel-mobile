import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';


class Pin extends StatefulWidget {
  final int pinLength;
  final Function(String) onPinComplete;
  final VoidCallback? onBiometricPressed;
  final bool showBiometric;
  final bool showForgotPin;
  final VoidCallback? onForgotPin;
  final String? title;
  final Widget? headerWidget;
  final bool autoVerify;

  const Pin({
    super.key,
    this.pinLength = 6,
    required this.onPinComplete,
    this.onBiometricPressed,
    this.showBiometric = true,
    this.showForgotPin = true,
    this.onForgotPin,
    this.title,
    this.headerWidget,
    this.autoVerify = true,
  });

  @override
  State<Pin> createState() => _PinState();
}

class _PinState extends State<Pin> {
  String _pin = '';

  void _onNumberPressed(String number) {
    if (_pin.length < widget.pinLength) {
      setState(() {
        _pin += number;
      });

      
      if (_pin.length == widget.pinLength && widget.autoVerify) {
        Future.delayed(const Duration(milliseconds: 300), () {
          widget.onPinComplete(_pin);
        });
      }
    }
  }

  void _onDeletePressed() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin = _pin.substring(0, _pin.length - 1);
      });
    }
  }

  void _onBiometricPressed() {
    if (widget.onBiometricPressed != null) {
      widget.onBiometricPressed!();
    }
  }

 
  void clearPin() {
    setState(() {
      _pin = '';
    });
  }


  String getCurrentPin() {
    return _pin;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        
        if (widget.headerWidget != null)
          widget.headerWidget!
        else if (widget.title != null)
          Text(
            widget.title!,
            style: AppTextStyle.labelForm,
          ),

          
        if (widget.headerWidget != null || widget.title != null)
          const SizedBox(height: 10),

        //inputan pin
        _buildPinDashesDisplay(),

        const SizedBox(height: 15),

        //tombol angka
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              _buildNumberRow(['1', '2', '3']),
              const SizedBox(height: 16),
              _buildNumberRow(['4', '5', '6']),
              const SizedBox(height: 16),
              _buildNumberRow(['7', '8', '9']),
              const SizedBox(height: 16),
              _buildBottomRow(),
            ],
          ),
        ),

        //lupa PIN
        if (widget.showForgotPin) ...[
          const SizedBox(height: 10),
          TextButton(
            onPressed: widget.onForgotPin,
            child: const Text(
              'Lupa PIN?',
              style: AppTextStyle.otpKet
              ),
            
          ),
        ],
      ],
    );
  }

  Widget _buildPinDashesDisplay() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.pinLength,
          (index) {
            
            final bool hasValue = index < _pin.length;
            final String displayValue = hasValue ? _pin[index] : '';

            return SizedBox(
              width: 30,
              child: Center(
                child: Text(
                  displayValue.isEmpty ? ' ' : displayValue,
                  style: AppTextStyle.numberPIN,
                  ),
                ),
              
            );
          },
        ),
      ),
    );
  }

  Widget _buildNumberRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers
          .map((number) => NumPadButton(
                number: number,
                onPressed: () => _onNumberPressed(number),
              ))
          .toList(),
    );
  }

  Widget _buildBottomRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Biometric button
        widget.showBiometric
            ? NumPadButton(
                icon: Icons.fingerprint,
                onPressed: _onBiometricPressed,
                isFilled: true,
              )
            : const SizedBox(width: 42, height: 42), 
        NumPadButton(
          number: '0',
          onPressed: () => _onNumberPressed('0'),
        ),
        NumPadButton(
          icon: Icons.clear_outlined,
          onPressed: _onDeletePressed,
          isFilled: true,
        ),
      ],
    );
  }
}

class NumPadButton extends StatefulWidget {
  final String? number;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool isFilled;

  const NumPadButton({
    super.key,
    this.number,
    this.icon,
    required this.onPressed,
    this.isFilled = false,
  });

  @override
  State<NumPadButton> createState() => _NumPadButtonState();
}

class _NumPadButtonState extends State<NumPadButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.isFilled
                ? (_isPressed
                    ? const Color(0xFF3A8FEF)
                    : const Color(0xFF4A9FFF))
                : (_isPressed
                    
                    ? const Color(0xFF4A9FFF).withOpacity(0.2)
                    : _isHovered
                        
                        ? const Color(0xFF4A9FFF).withOpacity(0.05)
                        : Colors.transparent),
            border: Border.all(
              color: widget.isFilled
                  ? const Color(0xFF4A9FFF)
                  : (_isPressed || _isHovered
                      ? const Color(0xFF4A9FFF)
                     
                      : const Color(0xFF4A9FFF).withOpacity(0.5)),
              width: 2,
            ),
          ),
          child: Center(
            child: widget.number != null
                ? Text(
                    widget.number!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: widget.isFilled
                          ? Colors.white
                          : const Color(0xFF4A9FFF),
                    ),
                  )
                : Icon(
                    widget.icon,
                    color: widget.isFilled
                        ? Colors.white
                        : const Color(0xFF4A9FFF),
                    size: 20,
                  ),
          ),
        ),
      ),
    );
  }
}