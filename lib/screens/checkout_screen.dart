import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/order_model.dart';
import '../services/storage_service.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController addressController = TextEditingController();

  String paymentMethod = "Cash on Delivery";

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  double get total {
    double sum = 0;

    for (final item in StorageService.cart) {
      sum += item.totalPrice;
    }

    return sum;
  }

  void placeOrder() {
    if (StorageService.cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your cart is empty"),
        ),
      );
      return;
    }

    if (addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter delivery address"),
        ),
      );
      return;
    }

    final order = OrderModel(
      orderId: const Uuid().v4().substring(0, 8).toUpperCase(),
      orderDate: DateTime.now(),
      items: List.from(StorageService.cart),
      totalAmount: total,
      paymentMethod: paymentMethod,
      deliveryAddress: addressController.text.trim(),
      orderStatus: "Order Placed",
      paymentStatus:
          paymentMethod == "Cash on Delivery" ? "Pending" : "Paid",
    );

    StorageService.orders.add(order);

    StorageService.cart.clear();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Delivery Address",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your address",
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Payment Method",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              initialValue: paymentMethod,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Cash on Delivery",
                  child: Text("Cash on Delivery"),
                ),
                DropdownMenuItem(
                  value: "UPI",
                  child: Text("UPI"),
                ),
                DropdownMenuItem(
                  value: "Credit / Debit Card",
                  child: Text("Credit / Debit Card"),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    paymentMethod = value;
                  });
                }
              },
            ),

            const SizedBox(height: 30),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Amount",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "₹${total.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: placeOrder,
                child: const Text(
                  "Place Order",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}