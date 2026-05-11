// kurs_uang_page.dart
import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/table_custom.dart';
import 'package:simpel/widgets/navbar_dash.dart';
import 'package:simpel/widgets/swapp_button.dart';
import 'package:simpel/widgets/input_table.dart';

class KursUangPage extends StatefulWidget {
  const KursUangPage({super.key});

  @override
  State<KursUangPage> createState() => _KursUangPageState();
}

class _KursUangPageState extends State<KursUangPage> {
  // Currency Converter State
  String fromCurrency = 'Indonesia (Rp)';
  String fromFlag = '🇮🇩';
  String toCurrency = 'United States (USD)';
  String toFlag = '🇺🇸';

  // Text Controllers
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();

  // Currency Data
  final List<CurrencyData> currencyList = [
    CurrencyData(
      code: 'USD',
      flag: '🇺🇸',
      buyPrice: 'Rp16.302,-',
      sellPrice: 'Rp16.505,-',
    ),
    CurrencyData(
      code: 'SGD',
      flag: '🇸🇬',
      buyPrice: 'Rp12.202,-',
      sellPrice: 'Rp12.215,-',
    ),
    CurrencyData(
      code: 'CNY',
      flag: '🇨🇳',
      buyPrice: 'Rp2.245,-',
      sellPrice: 'Rp2.552,-',
    ),
    CurrencyData(
      code: 'EUR',
      flag: '🇪🇺',
      buyPrice: 'Rp17.542,-',
      sellPrice: 'Rp17.119,-',
    ),
  ];

  void _swapCurrencies() {
    setState(() {
      final tempCurrency = fromCurrency;
      final tempFlag = fromFlag;
      final tempText = _fromController.text;

      fromCurrency = toCurrency;
      fromFlag = toFlag;
      _fromController.text = _toController.text;

      toCurrency = tempCurrency;
      toFlag = tempFlag;
      _toController.text = tempText;
    });
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'KURS Mata Uang',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    const Text(
                      'Nominal pembelian dan penjualan di konversikan ke dalam mata uang Indonesia Rupiah (Rp).',
                      style: AppTextStyle.text,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                
                    // Currency Section (Header + List)
                    TableCustom(
                      currencies: currencyList,
                      headerCurrency: 'Currency',
                      headerBuy: 'Beli',
                      headerSell: 'Jual',
                    ),
                
                    const SizedBox(height: 32),
                
                    // From Currency Input
                    InputTable(
                      label: 'Dari :',
                      selectedCurrency: fromCurrency,
                      flagEmoji: fromFlag,
                      hintText: 'Masukkan Nominal',
                      controller: _fromController,
                      onCurrencyTap: () {
                        // Handle currency selection
                      },
                      onChanged: (value) {
                        // Handle conversion
                      },
                    ),
                
                    const SizedBox(height: 16),
                
                    // Swap Button
                    SwapButton(
                      onPressed: _swapCurrencies,
                      backgroundColor: Colors.green,
                      iconColor: Colors.white,
                      size: 48,
                    ),
                
                    const SizedBox(height: 16),
                
                    // To Currency Input
                    InputTable(
                      label: 'Ke :',
                      selectedCurrency: toCurrency,
                      flagEmoji: toFlag,
                      hintText: 'Masukkan Nominal',
                      controller: _toController,
                      onCurrencyTap: () {
                        // Handle currency selection
                      },
                      onChanged: (value) {
                        // Handle conversion
                      },
                    ),
                
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}