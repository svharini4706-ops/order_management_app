import 'package:flutter/material.dart';

import '../models/order_model.dart';

class OrderTrackingScreen extends StatefulWidget {
  final OrderModel order;

  const OrderTrackingScreen({
    super.key,
    required this.order,
  });

  @override
  State<OrderTrackingScreen> createState() =>
      _OrderTrackingScreenState();
}

class _OrderTrackingScreenState
    extends State<OrderTrackingScreen> {
  final List<String> stages = [
    "Order Placed",
    "Confirmed",
    "Preparing",
    "Out for Delivery",
    "Delivered",
  ];

  int get currentStage {
    final index = stages.indexOf(widget.order.orderStatus);
    return index == -1 ? 0 : index;
  }

  void nextStage() {
    if (currentStage < stages.length - 1) {
      setState(() {
        widget.order.orderStatus = stages[currentStage + 1];
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Order already delivered."),
        ),
      );
    }
  }

  Widget buildStep(int index) {
    final completed = index <= currentStage;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              completed
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: completed ? Colors.green : Colors.grey,
              size: 30,
            ),
            if (index != stages.length - 1)
              Container(
                width: 3,
                height: 50,
                color:
                    completed ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              stages[index],
              style: TextStyle(
                fontSize: 18,
                fontWeight: completed
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: completed
                    ? Colors.green
                    : Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Track Order"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.confirmation_number),
                      title: const Text("Order ID"),
                      subtitle: Text(widget.order.orderId),
                    ),
                    ListTile(
                      leading: const Icon(Icons.local_shipping),
                      title: const Text("Current Status"),
                      subtitle: Text(widget.order.orderStatus),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: stages.length,
                itemBuilder: (context, index) {
                  return buildStep(index);
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text("Next Stage (Demo)"),
                onPressed: nextStage,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Demo Button: Press to simulate order progress.",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}