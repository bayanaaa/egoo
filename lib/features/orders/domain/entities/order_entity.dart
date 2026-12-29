enum OrderType {taxi , delivery}

class OrderEntity {
  const OrderEntity({
    required this.id,
    required this.type,
    required this.dateLabel,
    required this.from, 
    required this.to,
    required this.duration,
    required this.tariff,
    required this.price
  });

  final String id;
  final OrderType type;
  final String dateLabel;
  final String from;
  final String to;
  final int duration;
  final String tariff;
  final int price;
}