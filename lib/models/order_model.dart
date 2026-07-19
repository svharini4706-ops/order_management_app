import 'cart_item.dart';

class OrderModel {
  final String orderId;
  final DateTime orderDate;
  final List<CartItem> items;

  final double totalAmount;

  final String paymentMethod;

  final String deliveryAddress;

  String orderStatus;

  final String paymentStatus;

  OrderModel({
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    required this.deliveryAddress,
    required this.orderStatus,
    required this.paymentStatus,
  });
}