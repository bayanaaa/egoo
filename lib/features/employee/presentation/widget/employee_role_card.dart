import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_primary_button.dart';
import 'package:flutter/material.dart';

class EmployeeRoleCard extends StatelessWidget {
  const EmployeeRoleCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.description,
    required this.steps,
    required this.buttonText,
    required this.onButtonTap,
  });

  final String imageAsset; 
  final String title;
  final String description;
  final List<String> steps;
  final String buttonText;
  final VoidCallback onButtonTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppCard(
          padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(imageAsset, height: 30),
                    const SizedBox(width: 10),
                    Expanded(child: Text(title, style: AppTextStyles.bold18)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(description, style: AppTextStyles.medium16),
                const SizedBox(height: 10),
                const Text('Как начать:', style: AppTextStyles.bold16),
                const SizedBox(height: 6),
                Column(
                  spacing: 12,
                  children: [
                    for (var i = 0; i < steps.length; i++)
                      _StepRow(number: i + 1, text: steps[i]),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        AppPrimaryButton(text: buttonText, onPressed: onButtonTap),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 23,
          height: 23,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.textPrimary,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: AppTextStyles.medium16)),
      ],
    );
  }
}