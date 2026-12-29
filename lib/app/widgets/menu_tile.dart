import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.onTap,
  });

  final String iconAsset;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 44,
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
              child: SvgPicture.asset(
                iconAsset,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.iconMuted,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: AppTextStyles.menuItem)),
            SvgPicture.asset(AppAssets.arrowOpen),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}
