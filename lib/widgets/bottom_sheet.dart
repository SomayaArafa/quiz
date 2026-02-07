import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/widgets/product_model.dart';

import '../cart_page.dart';
import 'cart_provider.dart';

class BottomSheetBody extends StatelessWidget {
  const BottomSheetBody({super.key, required this.product});

  final ProductDm product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Row(
            children: [
              Text(
                'Added to cart',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(width: 6),
              Icon(Icons.check_circle, color: Colors.green, size: 18),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              onPressed: () {
                context.read<CartProvider>().add(
                  product,
                );
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CartPage(),
                  ),
                );
              },
              child: const Text(
                'View Cart',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.blueAccent, width: 1)),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Continue Shopping',
                style: TextStyle(color: Colors.blueAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
