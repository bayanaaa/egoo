import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/payment/presentation/widget/payment_option_tile.dart';
import 'package:flutter/material.dart';

enum PaymentMethod { transfer, cash }

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selected = PaymentMethod.transfer;

  void _select(PaymentMethod method) {
    setState(() => _selected = method);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Способ оплаты'),
            // const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                spacing: 12,
                children: [
                  PaymentOptionTile(
                    title: 'Оплата переводом',
                    iconAsset: AppAssets.cardIcon,
                    value: _selected == PaymentMethod.transfer,
                    onChanged: (_) => _select(PaymentMethod.transfer),
                  ),
                  PaymentOptionTile(
                    title: 'Оплата наличкой',
                    iconAsset: AppAssets.settingsIcon,
                    value: _selected == PaymentMethod.cash,
                    onChanged: (_) => _select(PaymentMethod.cash),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}