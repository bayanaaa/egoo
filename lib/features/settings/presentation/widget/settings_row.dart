import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:flutter_svg/svg.dart';

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.title,
    this.value,
    this.showArrow = false,
    this.trailing,
    this.onTap,
    this.showDivider = true,
  });

  final String title;
  final String? value;
  final bool showArrow;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: showDivider ? 12 : 0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            border: showDivider
                ? const Border(
                    bottom: BorderSide(color: AppColors.rowDivider, width: 0.5),
                  )
                : null,
          ),
          child: Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.settingsLabel)),
              if(value != null ) Text(value! , style:  AppTextStyles.settingsValue,),
              if (showArrow)...[
                const SizedBox(width: 7,),
                 SvgPicture.asset(AppAssets.arrowOpen)
              ],
              if( trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
