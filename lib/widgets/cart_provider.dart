import 'package:flutter/material.dart';
import 'package:quiz/widgets/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductDm> _items = [];

  List<ProductDm> get items => _items;

  void add(ProductDm product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(ProductDm product) {
    _items.remove(product);
    notifyListeners();
  }
  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.price);
}