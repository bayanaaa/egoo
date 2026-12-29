import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/features/orders/domain/entities/order_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        spacing: 12,
        children: [
          _RoutePoint(
            iconAsset: AppAssets.fromIcon,
            label: 'Откуда',
            value: order.from,
          ),
          _RoutePoint(
            iconAsset: AppAssets.toIcon,
            label: 'Куда',
            value: order.to,
          ),
          const SizedBox(height: 3),
          _Meta(duration: order.duration, tarrif: order.tariff),
        ],
      ),
    );
  }
}

class _RoutePoint extends StatelessWidget {
  const _RoutePoint({
    required this.iconAsset,
    required this.label,
    required this.value,
  });

  final String iconAsset;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.iconBox,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            iconAsset,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.textPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Text(label, style: AppTextStyles.routeLabel),
              Text(value, style: AppTextStyles.routeValue),
            ],
          ),
        ),
      ],
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.duration, required this.tarrif});

  final int duration;
  final String tarrif;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(AppAssets.timeIcon, width: 16, height: 16),
        const SizedBox(width: 5),
        Text('$durationмин.', style: AppTextStyles.orderMeta),
        if (tarrif != null) ...[
          const SizedBox(width: 6),
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.textMuted,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(tarrif, style: AppTextStyles.orderMeta),
        ],
      ],
    );
  }
}
