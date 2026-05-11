// widgets/currency_section.dart
import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';

class CurrencyData {
  final String code;
  final String flag;
  final String buyPrice;
  final String sellPrice;

  CurrencyData({
    required this.code,
    required this.flag,
    required this.buyPrice,
    required this.sellPrice,
  });
}

class TableCustom extends StatelessWidget {
  final List<CurrencyData> currencies;
  final String headerCurrency;
  final String headerBuy;
  final String headerSell;

  const TableCustom({
    super.key,
    required this.currencies,
    this.headerCurrency = 'Currency',
    this.headerBuy = 'Beli',
    this.headerSell = 'Jual',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      headerCurrency,
                      style: AppTextStyle.text.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      headerBuy,
                      style: AppTextStyle.text.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      headerSell,
                      style: AppTextStyle.text.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            // Border hanya di bawah header
            const Divider(
              height: 2, 
              color: AppColors.purple,
            ),
          ],
        ),
        
        
        ...currencies.map((currency) {
          return _buildCurrencyRow(
            currency.code,
            currency.flag,
            currency.buyPrice,
            currency.sellPrice,
          );
        }).toList(),
      ],
    );
  }

  Widget _buildCurrencyRow(
    String currencyCode,
    String flagEmoji,
    String buyPrice,
    String sellPrice,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          // Currency Info
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  flagEmoji,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 8),
                Text(
                  currencyCode,
                  style: AppTextStyle.text.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // Buy Price
          Expanded(
            flex: 2,
            child: Text(
              buyPrice,
              style: AppTextStyle.text.copyWith(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Sell Price
          Expanded(
            flex: 2,
            child: Text(
              sellPrice,
              style: AppTextStyle.text.copyWith(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}