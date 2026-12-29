import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

Future<bool?> showConfirmDialog(
  BuildContext context, {
  required String title,
  String confirmText = 'Да',
  String cancelText = 'Отмена',
  bool isDanger = true,
  String? message,
}) {
  return showDialog<bool>(
    context: context,
    barrierColor: AppColors.sheetBarrier,
    builder: (dialogContext) => Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 20, 10, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SizedBox(
                width: double.infinity,
                child: Text(title, style: AppTextStyles.sheetTitle, textAlign: TextAlign.center,),
              ),
            ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
                child: SizedBox(
                  width: double.infinity,
                  child: Text(message, style: AppTextStyles.routeLabel, textAlign: TextAlign.center,),
                ),
              ),
            const SizedBox(height: 20),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: _DialogButton(
                    text: confirmText,
                    background: isDanger ? AppColors.danger : AppColors.primary,
                    textColor: Colors.white,
                    onTap: () => Navigator.of(dialogContext).pop(true),
                  ),
                ),
                Expanded(
                  child: _DialogButton(
                    text: cancelText,
                    background: const Color(0xFF9EA9B7),
                    textColor: Colors.white,
                    onTap: () => Navigator.of(dialogContext).pop(false),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.text,
    required this.background,
    required this.textColor,
    required this.onTap,
  });

  final String text;
  final Color background;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.chipTextSelected.copyWith(color: textColor),
        ),
      ),
    );
  }
}
