import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product_model.dart';
import '../services/storage_service.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onCartUpdated;

  const ProductCard({
    super.key,
    required this.product,
    required this.onCartUpdated,
  });

  void addToCart(BuildContext context) {
    bool found = false;

    for (final item in StorageService.cart) {
      if (item.product.id == product.id) {
        item.quantity++;
        found = true;
        break;
      }
    }

    if (!found) {
      StorageService.cart.add(
        CartItem(product: product),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product.name} added to cart"),
      ),
    );

    onCartUpdated();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Image.network(
              product.image,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    size: 70,
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(
                  product.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  "₹${product.price.toStringAsFixed(0)}",
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Add to Cart"),
                    onPressed: () => addToCart(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}