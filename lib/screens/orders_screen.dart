import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/storage_service.dart';
import 'cart_screen.dart';
import 'order_tracking_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  void _cancelOrder(int index) {
    final order = StorageService.orders[index];

    if (order.orderStatus == "Preparing" ||
        order.orderStatus == "Out for Delivery" ||
        order.orderStatus == "Delivered") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Order cannot be cancelled after Preparing stage.",
          ),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Cancel Order"),
          content: const Text(
            "Are you sure you want to cancel this order?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("No"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                setState(() {
                  order.orderStatus = "Cancelled";
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Order cancelled successfully.",
                    ),
                  ),
                );
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  void _reorder(int index) {
    StorageService.cart.clear();

    StorageService.cart.addAll(
      StorageService.orders[index].items,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CartScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orders = StorageService.orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order History"),
        centerTitle: true,
      ),
      body: orders.isEmpty
          ? const Center(
              child: Text(
                "No Orders Found",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order ID : ${order.orderId}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Order Date : ${DateFormat('dd-MM-yyyy').format(order.orderDate)}",
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Total Amount : ₹${order.totalAmount.toStringAsFixed(0)}",
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Payment Method : ${order.paymentMethod}",
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Delivery Address : ${order.deliveryAddress}",
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            const Text(
                              "Status : ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Chip(
                              label: Text(order.orderStatus),
                              backgroundColor:
                                  Colors.blue.shade100,
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(
                                  Icons.local_shipping,
                                ),
                                label: const Text("Track"),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          OrderTrackingScreen(
                                        order: order,
                                      ),
                                    ),
                                  ).then((_) {
                                    if (mounted) {
                                      setState(() {});
                                    }
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.refresh),
                                label: const Text("Reorder"),
                                onPressed: () {
                                  _reorder(index);
                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.cancel),
                            label: const Text("Cancel Order"),
                            onPressed: () {
                              _cancelOrder(index);
                            },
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
}