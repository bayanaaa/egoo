import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:first_app/app/widgets/app_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentOptionTile extends StatelessWidget {
  const PaymentOptionTile({
    super.key,
    required this.title,
    required this.iconAsset,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String iconAsset;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.iconBox,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SvgPicture.asset(iconAsset),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: AppTextStyles.menuItem)),
          SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: AppSwitch(value: value, onChanged: onChanged),
            ),
          ),
        ],
      ),
    );
  }
}
