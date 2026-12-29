import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_header.dart';
import 'package:first_app/features/orders/domain/entities/order_entity.dart';
import 'package:first_app/features/orders/presentation/widgets/order_card.dart';
import 'package:first_app/features/orders/presentation/widgets/order_type_tabs.dart';
import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrderType? _filter;

  static const _orders = [
    OrderEntity(
      id: '1',
      type: OrderType.taxi,
      dateLabel: 'Сегодня',
      from: 'ул. Боконбаева 249',
      to: 'ТЦ Bishkek Park',
      duration: 10,
      tariff: 'Эконом',
      price: 410,
    ),
    OrderEntity(
      id: '2',
      type: OrderType.taxi,
      dateLabel: 'Вчера',
      from: 'ул. Боконбаева 249',
      to: 'ТЦ Bishkek Park',
      duration: 10,
      tariff: 'Эконом',
      price: 410,
    ),
    OrderEntity(
      id: '3',
      type: OrderType.taxi,
      dateLabel: '08.09.2027',
      from: 'ул. Боконбаева 249',
      to: 'ТЦ Bishkek Park',
      duration: 10,
      tariff: 'Эконом',
      price: 410,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final items = _filter == null
        ? _orders
        : _orders.where((o) => o.type == _filter).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'Мои заказы'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OrderTypeTabs(
                selected: _filter,
                onChanged: (type) => setState(() => _filter = type),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: items.isEmpty
                  ? const Center(child: Text('Заказов пока нет'))
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 50),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final order = items[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.dateLabel,
                              style: AppTextStyles.dateLabel,
                            ),
                            const SizedBox(height: 7),
                            OrderCard(order: order),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}