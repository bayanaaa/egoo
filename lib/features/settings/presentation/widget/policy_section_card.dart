import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/features/legal/domain/entities/policy_section.dart';
import 'package:flutter/material.dart';

class PolicySectionCard extends StatelessWidget {
  const PolicySectionCard({super.key, required this.section});

  final PolicySection section;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 15,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(section.title, style: AppTextStyles.bold18),
          if (section.intro != null) ...[
            const SizedBox(height: 4),
            Text(section.intro!, style: AppTextStyles.medium16),
          ],
          for (final block in section.blocks) ...[
            const SizedBox(height: 12),
            if (block.heading != null)
              Text(block.heading!, style: AppTextStyles.semibold16),
            for (final item in block.bullets) _Bullet(text: item),
          ],
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8), // отступ списка слева
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: AppTextStyles.medium16),
          Expanded(child: Text(text, style: AppTextStyles.medium16)),
        ],
      ),
    );
  }
}