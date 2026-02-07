import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/widgets/cart_elevated_button.dart';
import 'package:quiz/widgets/cart_item_widget.dart';
import 'package:quiz/widgets/cart_provider.dart';
import 'package:quiz/widgets/summary_cart_widget.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: buildAppBar(context, cart),
      body: cart.items.isEmpty
      ? const Center(
      child:  Text(
      'Your cart is empty',
      ),
      )
          : Column(
      children: [
      
      Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: SummaryCartWidget(cart: cart),
      ),
      const SizedBox(height: 10),
      
      Expanded(
      child: ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: cart.items.length,
      itemBuilder: (context, index) {
      final product = cart.items[index];
      return CartItemWidget(
      product: product,
      onRemove: () {
      cart.remove(product);
      },
      );
      },
      ),
      ),
      
      const SizedBox(width:double.infinity,child: Padding(
        padding: EdgeInsets.all(8.0),
        child: CartElevatedButton(),
      )),
      ],
      ),
      ),
    );
  }

  AppBar buildAppBar(BuildContext context, CartProvider cart) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
      icon:  const Icon(Icons.arrow_back_ios_new_outlined, color: Colors.blueAccent),
  onPressed: () => Navigator.pop(context),
  ),
  title: const Text(
  'My Cart',
  style: TextStyle(
  color: Colors.black,
  fontSize: 20,
  fontWeight: FontWeight.bold,
  ),
  ),
  centerTitle: true,
  actions: [
  Stack(
  children: [
  Image.asset('assets/shopping-basket-01.png'),
  if (cart.items.isNotEmpty)
  Positioned(
  left: 8,
  top: 8,
  child: Container(
  padding: const EdgeInsets.all(4),
  decoration: const BoxDecoration(
  color: Colors.red,
  shape: BoxShape.circle,
  ),
  constraints: const BoxConstraints(
  minWidth: 18,
  minHeight: 18,
  ),
  child: Text(
  '${cart.items.length}',
  style: const TextStyle(
  color: Colors.white,
  fontSize: 10,
  fontWeight: FontWeight.bold,
  ),
  textAlign: TextAlign.center,
  ),
  ),
  ),
  ],
  ),
  ],
  );
  }
}

