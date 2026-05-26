import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../utils/sample_data.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [
    CartItem(product: listingProducts[0], quantity: 1),
    CartItem(product: listingProducts[1], quantity: 2),
    CartItem(product: listingProducts[2], quantity: 1),
  ];

  List<CartItem> get items => List.unmodifiable(_items);

  int get count => _items.fold(0, (total, item) => total + item.quantity);

  double get subtotal => _items.fold(0, (total, item) => total + item.total);

  double get shipping => 1500.0;

  double get tax => 4200.0;

  double get total => subtotal + shipping + tax;

  void addProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeProduct(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void increment(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity += 1;
      notifyListeners();
    }
  }

  void decrement(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      final item = _items[index];
      if (item.quantity > 1) {
        item.quantity -= 1;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
