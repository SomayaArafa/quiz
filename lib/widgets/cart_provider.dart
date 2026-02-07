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
  void updateQuantity(ProductDm product, int newQuantity) {
    final index = _items.indexOf(product);
    if (index != -1) {
      _items[index].quantity = newQuantity;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + (item.price * (item.quantity ?? 1)));
  }
}