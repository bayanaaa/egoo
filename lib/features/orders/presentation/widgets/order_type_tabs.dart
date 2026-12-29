import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/features/orders/domain/entities/order_entity.dart';
import 'package:flutter/material.dart';

class OrderTypeTabs extends StatelessWidget {
  const OrderTypeTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final OrderType? selected;
  final ValueChanged<OrderType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        _Chip(
          label: 'Всё',
          active: selected == null,
          onTap: () => onChanged(null),
        ),
        _Chip(
          label: 'Такси',
          active: selected == OrderType.taxi,
          onTap: () => onChanged(OrderType.taxi),
        ),
        _Chip(
          label: 'Доставка',
          active: selected == OrderType.delivery,
          onTap: () => onChanged(OrderType.delivery),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        constraints: const BoxConstraints(minWidth: 75),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: active
              ? AppTextStyles.chipTextSelected
              : AppTextStyles.chipText,
        ),
      ),
    );
  }
}
