import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/employee/presentation/widget/employee_role_card.dart';
import 'package:first_app/features/employee/presentation/widget/info_note.dart';
import 'package:flutter/material.dart';

class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Стать сотрудником'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
                child: Column(
                  children: [
                    EmployeeRoleCard(
                      imageAsset: AppAssets.taxiIcon,
                      title: 'Водитель (Такси)',
                      description:
                          'Работайте водителем и принимайте заказы через приложение.',
                      steps: const [
                        'Скачайте наше приложение для Такси',
                        'Пройдите регистрацию',
                        'Начните принимать заказы',
                      ],
                      buttonText: 'Скачать приложение',
                      onButtonTap: () {}, 
                    ),
                    const SizedBox(height: 20),
                    EmployeeRoleCard(
                      imageAsset: AppAssets.courierIcon,
                      title: 'Курьер',
                      description: 'Доставляйте заказы и получайте доход',
                      steps: const [
                        'Пройдите в офис',
                        'Пройдите регистрацию',
                        'Получайте доступ к заказам',
                      ],
                      buttonText: 'Показать адрес офиса',
                      onButtonTap: () {}, 
                    ),
                    const SizedBox(height: 20),
                    const Column(
                      spacing: 8,
                      children: [
                        InfoNote(text: 'Регистрация для водителей полностью онлайн'),
                        InfoNote(text: 'Регистрация для курьеров проходит в офисе.'),
                      ],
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