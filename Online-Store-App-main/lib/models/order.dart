import 'cart_item.dart';

class Order {
  final String id;
  final DateTime date;
  final double totalAmount;
  final List<CartItem> items;
  final String status;
  final String paymentMethod;
  final String shippingAddress;

  Order({
    required this.id,
    required this.date,
    required this.totalAmount,
    required this.items,
    required this.status,
    required this.paymentMethod,
    required this.shippingAddress,
  });
}