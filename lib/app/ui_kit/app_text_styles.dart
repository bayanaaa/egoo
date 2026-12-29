import 'package:flutter/material.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';

abstract final class AppTextStyles {
  static const header = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitle,
  );

   static const bold20primary = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textTitle,
  );


  static const menuItem = TextStyle(
    fontSize: 18,
    height: 25 / 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const section = TextStyle(
    fontSize: 16,
    height: 25 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSection,
  );

  static const text14 = TextStyle(
    fontSize: 14,
    height: 25 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSection,
  );

  static const btnText = TextStyle(
    fontSize: 16,
    height: 25 / 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
  static const chipText = TextStyle(
    fontSize: 16,
    height: 18 / 14,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
  static const chipTextSelected = TextStyle(
    fontSize: 16,
    height: 18 / 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  static const dateLabel = TextStyle(
    fontSize: 15,
    height: 18 / 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
  static const routeLabel = TextStyle(
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );
  static const routeValue = TextStyle(
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

   static const bold16 = TextStyle(
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const orderMeta = TextStyle(
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textMuted,
  );
  static const price = TextStyle(
    fontSize: 20,
    height: 22 / 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const settingsLabel = TextStyle(
    fontSize: 16,
    height: 25 / 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static const settingsValue = TextStyle(
    fontSize: 16,
    height: 25 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );
  static const sheetTitle = TextStyle(
    fontSize: 20,
    height: 25 / 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitle,
  );
  static const sheetOption = TextStyle(
    fontSize: 18,
    height: 25 / 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textTitle,
  );
 
  static const bold18 = TextStyle(
  fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textTitle,
);
static const semibold16 = TextStyle(
  fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textTitle,
);
static const medium16 = TextStyle(
  fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textTitle,
);
}
