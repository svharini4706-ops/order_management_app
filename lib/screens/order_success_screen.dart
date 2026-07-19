import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/order_model.dart';
import 'home_screen.dart';
import 'orders_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  final OrderModel order;

  const OrderSuccessScreen({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {

    final estimated =
        order.orderDate.add(const Duration(days: 3));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Successful"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 120,
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                "Order Placed Successfully!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Column(
                children: [

                  ListTile(
                    title: const Text("Order ID"),
                    subtitle: Text(order.orderId),
                  ),

                  ListTile(
                    title: const Text("Order Date"),
                    subtitle: Text(
                      DateFormat("dd-MM-yyyy")
                          .format(order.orderDate),
                    ),
                  ),

                  ListTile(
                    title: const Text("Estimated Delivery"),
                    subtitle: Text(
                      DateFormat("dd-MM-yyyy")
                          .format(estimated),
                    ),
                  ),

                  ListTile(
                    title: const Text("Payment Status"),
                    subtitle: Text(order.paymentStatus),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HomeScreen(),
                  ),
                  (route) => false,
                );

              },
              child:
                  const Text("Continue Shopping"),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () {

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const OrdersScreen(),
                  ),
                );

              },
              child: const Text("View Orders"),
            ),
          ],
        ),
      ),
    );
  }
}