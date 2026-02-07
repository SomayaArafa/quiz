import 'package:flutter/material.dart';
import 'package:quiz/widgets/shopping_item.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final List items = [
    const ShoppingItem(
        image: 'assets/image 46.png',
        name: 'Samsung 65-Inch Neo QLED 4K Smart TV QA6...',
        price: '32,899 EGP'),
    const ShoppingItem(
        image: 'assets/image 28.png',
        name: 'Apple 2025 MacBook Air 13-inch Laptop with....',
        price: '51,000 EGP'),
    const ShoppingItem(
        image: 'assets/image 48.png',
        name: 'POLAR Ignite 3 GPS Smartwatch iPhone ....',
        price: '19,500 EGP'),
    const ShoppingItem(
        image: 'assets/image 49.png',
        name: 'Soundcore by Anker Life Q30 Hybrid Active Noise...',
        price: '3,950 EGP'),
    const ShoppingItem(
        image: 'assets/image 50.png',
        name: 'HONOR 400 5G Smartphone, 200MP AI ....',
        price: '21,999 EGP'),
    const ShoppingItem(
        image: 'assets/image 52.png',
        name: 'JBL Go 4 Portable Bluetooth Speaker with I...',
        price: '1,899 EGP')
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  'assets/logo.png',
                ),
              ),
              actions: [Image.asset('assets/shopping-basket-01.png')],
            ),
            body: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20.0),
                  child: Text('Recommendations ',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.6,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ShoppingItem(
                        image: item.image,
                        name: item.name,
                        price: '${item.price} EGP',
                      );
                    },
                  ),
                ),
              ],
            )));
  }
}
