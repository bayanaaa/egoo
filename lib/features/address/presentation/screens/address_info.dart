import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_confirm.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/features/address/presentation/widget/info_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddressInfo extends StatelessWidget {
  const AddressInfo({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: title,
              actionIcon: AppAssets.delIcon,
              onActionTap: () async {
                final ok = await showConfirmDialog(
                  context,
                  title: 'Удалить запись?',
                  confirmText: 'Удалить',
                );
                if (ok == true && context.mounted) {
                  context.pop();
                }
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCard(
                      padding: const EdgeInsets.fromLTRB(17, 18, 17, 8),
                      child: Column(
                        spacing: 10,
                        children: [
                          InfoField(label: 'Название', value: title),
                          const InfoField(
                            label: 'Адрес',
                            value: 'ТЦ Bishkek Park',
                          ),
                          const InfoField(label: 'Подъезд', value: '1'),
                          const InfoField(
                            label: 'Комментарий водителю',
                            value: 'Никакой',
                            showDivider: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Доставка', style: AppTextStyles.chipText),
                    const SizedBox(height: 8),
                    AppCard(
                      padding: const EdgeInsets.fromLTRB(17, 18, 17, 8),
                      child: Column(
                        spacing: 10,
                        children: const [
                          InfoField(label: 'Квартира, офис', value: '5'),
                          InfoField(label: 'Этаж', value: '14'),
                          InfoField(label: 'Домофон', value: 'нету'),
                          InfoField(
                            label: 'Комментарий курьеру',
                            value: 'Никакой',
                            showDivider: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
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
                    'Выбрать местом назначения',
                    style: AppTextStyles.btnText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
