
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        leading: Image.asset('assets/logo.png'),
        actions: [Image.asset('assets/shopping-basket-01.png')],
      ),
    ));
  }
}
