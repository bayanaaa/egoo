import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_switch.dart';
import 'package:flutter/material.dart';

Future<void> showOptionsSheet(
  BuildContext context, {
  required String title,
  required String selected,
  required Map<String, String> options,
  required ValueChanged<String> onSelected,
}) {
  var current = selected;

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    barrierColor: AppColors.sheetBarrier,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => StatefulBuilder(
      builder: (context, setSheetState) {
        void select(String key) {
          setSheetState(() => current = key);
          onSelected(key);
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 5, 16, 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      width: 80,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.sheetHandle,
                        borderRadius: BorderRadius.circular(34),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(title, style: AppTextStyles.sheetTitle),
                const SizedBox(height: 16),
                for (final entry in options.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: GestureDetector(
                      onTap: () => select(entry.key),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(entry.value, style: AppTextStyles.sheetOption),
                            AppSwitch(
                              value: entry.key == current,
                              onChanged: (_) => select(entry.key),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
