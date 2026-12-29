import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/widgets/action_tile.dart';
import 'package:first_app/app/widgets/app_confirm.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/profile/presentation/widgets/profile_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class PersonalDataScreen extends StatelessWidget {
  const PersonalDataScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Выйти с аккаунта?',
      message: 'Вам придется повторно выполнить авторизацию',
      confirmText: 'Выйти',
    );
    if (ok == true && context.mounted) {
      context.go('/home');
    }
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Удалить аккаунт?',
      message: 'Ваш аккаунт удалится навсегда, и вам придется зарегистрироваться и выполнить авторизацию заново.',
      confirmText: 'Удалить',
    );
    if (ok == true && context.mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Данные'),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
                      child: Column(
                        children: [
                          Column(
                            spacing: 14,
                            children: [
                              const ProfileField(label: 'Имя', value: 'Раяна'),
                              const ProfileField(
                                label: 'Фамилия',
                                value: 'Райымкулова',
                              ),
                              const ProfileField(
                                label: 'Номер телефона',
                                value: '+996 700 000 000',
                              ),
                              ProfileField(
                                label: 'Рейтинг',
                                value: '5.0',
                                leading: SvgPicture.asset(
                                  AppAssets.starIcon,
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const Spacer(),
                          ActionTile(
                            iconAsset: AppAssets.logoutIcon,
                            iconBackground: AppColors.primary,
                            title: 'Выйти с аккаунта',
                            onTap: () => _logout(context),
                          ),
                          const SizedBox(height: 10),
                          ActionTile(
                            iconAsset: AppAssets.deleteIcon,
                            iconBackground: AppColors.danger,
                            title: 'Удалить аккаунт',
                            onTap: () => _deleteAccount(context),
                          ),
                        ],
                      ),
                    ),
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
