import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/data/privacy_policy_data.dart';
import 'package:first_app/features/legal/domain/entities/policy_section.dart';
import 'package:first_app/features/settings/presentation/widget/policy_section_card.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Конфиденциальность'),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 50),
                itemCount: privacyPolicySections.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    PolicySectionCard(section: privacyPolicySections[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}