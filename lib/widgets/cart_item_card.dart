
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';

class CartItemCard extends StatelessWidget {
  final Product product;
  final int quantity;

  const CartItemCard({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();

    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Product icon
            Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.shopping_bag,
                size: 35,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(width: 12),

            // Product information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '৳${product.price.toStringAsFixed(0)} each',
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Total: ৳${(product.price * quantity).toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Quantity controls
            Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        provider.decreaseQuantity(product.id);
                      },
                      icon: const Icon(
                        Icons.remove_circle_outline,
                      ),
                      color: AppColors.primary,
                    ),

                    Text(
                      '$quantity',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        provider.increaseQuantity(product.id);
                      },
                      icon: const Icon(
                        Icons.add_circle_outline,
                      ),
                      color: AppColors.primary,
                    ),
                  ],
                ),

                IconButton(
                  onPressed: () {
                    provider.removeFromCart(product.id);
                  },
                  icon: const Icon(Icons.delete_outline),
                  color: AppColors.danger,
                  tooltip: 'Remove product',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
