
import 'package:first_app/app/router/routes.dart';
import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/app/widgets/menu_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Мои адреса'),

            Expanded(
              child: Padding(
                padding: const EdgeInsetsGeometry.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    AppCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 15,
                      ),
                      child: Column(
                        spacing: 12,
                        children: [
                          MenuTile(
                            iconAsset: AppAssets.homeIcon,
                            title: 'Дом',
                            onTap: () => context.push(
                              Routes.addressInfo,
                              extra: 'Дом',
                            ),
                          ),
                          MenuTile(
                            iconAsset: AppAssets.workIcon,
                            title: 'Работа',
                            onTap: () => context.push(
                              Routes.addressInfo,
                              extra: 'Работа',
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Добавить адрес',
                          style: AppTextStyles.btnText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
