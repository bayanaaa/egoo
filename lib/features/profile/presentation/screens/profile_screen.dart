import 'package:first_app/app/router/routes.dart';
import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/app/widgets/menu_tile.dart';
import 'package:first_app/features/profile/presentation/widgets/profile_user_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const AppHeader(title: 'Профиль'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ProfileUserCard(name: 'Райымкулова Раяна',),
                   
                    const SizedBox(height: 14),

                    const Text('Общие', style: AppTextStyles.section),
                    const SizedBox(height: 8),
                    AppCard(
                      child: Column(
                        spacing: 12,
                        children: [
                          MenuTile(
                            iconAsset: AppAssets.ordersIcon,
                            title: 'Мои заказы',
                            onTap: () => context.push(Routes.orders),
                          ),
                          MenuTile(
                            iconAsset: AppAssets.addressIcon,
                            title: 'Мои адреса',
                            onTap: () => context.push(Routes.address),
                          ),
                          MenuTile(
                            iconAsset: AppAssets.cardIcon,
                            title: 'Способ оплаты',
                            onTap: () => context.push(Routes.paymentMethod),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text('Сервис', style: AppTextStyles.section),
                    const SizedBox(height: 8),
                    AppCard(
                      child: Column(
                        spacing: 12,
                        children: [
                          MenuTile(
                            iconAsset: AppAssets.settingsIcon,
                            title: 'Настройки',
                            onTap: () => context.push(Routes.settings),
                          ),
                          MenuTile(
                            iconAsset: AppAssets.employeeIcon,
                            title: 'Стать сотрудником',
                            onTap: () => context.push(Routes.employee),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
