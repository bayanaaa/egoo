import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/settings/presentation/widget/option_sheet.dart';
import 'package:first_app/features/settings/presentation/widget/settings_row.dart';
import 'package:first_app/app/widgets/app_switch.dart';
import 'package:flutter/material.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _languages = {'ru': 'Русский', 'ky': 'Кыргызча'};
  static const _themes = {
    'light': 'Светлая',
    'dark': 'Тёмная',
    'system': 'Системная',
  };

  String _language = 'ru';
  String _theme = 'light';
  bool _notifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Настройки'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Общие', style: AppTextStyles.section),
                  const SizedBox(height: 8),

                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),

                    child: Column(
                      children: [
                        SettingsRow(
                          title: 'Язык',
                          value: _languages[_language],
                          showArrow: true,
                          onTap: () => showOptionsSheet(
                            context,
                            title: 'Язык',
                            selected: _language,
                            options: _languages,
                            onSelected: (v) => setState(() => _language = v),
                          ),
                        ),
                        SettingsRow(
                          title: 'Тема',
                          value: _themes[_theme],
                          showArrow: true,
                          onTap: () => showOptionsSheet(
                            context,
                            title: 'Тема',
                            selected: _theme,
                            options: _themes,
                            onSelected: (v) => setState(() => _theme = v),
                          ),
                        ),
                        const SettingsRow(
                          title: 'Звуки',
                          value: 'Авто',
                          showArrow: false,
                        ),
                        SettingsRow(
                          title: 'Уведомления',
                          showDivider: false,

                          trailing: AppSwitch(
                            value: _notifications,
                            onChanged: (v) =>
                                setState(() => _notifications = v),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text('Другое', style: AppTextStyles.section),
                  const SizedBox(height: 8),
                  AppCard(
                    child: Column(
                      children: [
                        SettingsRow(
                          title: 'Политика конфиденциальности',
                          showArrow: true,
                          onTap: () => context.push('/privacy-policy'),
                        ),
                        SettingsRow(
                          title: 'Верси приложения',
                          value: '171.0, 1.0.7(1)',
                          showDivider: false,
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
    );
  }
}
