import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';


class CartItem {
  final String id;
  final String name;
  final double price;
  final int quantity;
  final String imageUrl;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });
}

class CartManager extends ChangeNotifier {
  final List<CartItem> _items = [];

  CartManager() {
    _loadCart();
  }

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(CartItem item) {
    _items.add(item);
    _saveCart();
    notifyListeners();
  }

  double get totalCost {
    return _items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }


  CartItem itemAt(int index) {
    return _items[index];
  }


  bool get isEmpty => _items.isEmpty;

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    _saveCart();
    notifyListeners();
  }

  void resetCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString('cart');
    if (cartJson != null) {
      final List<dynamic> cartList = jsonDecode(cartJson);
      _items.clear();
      _items.addAll(cartList.map((item) => CartItem(
        id: item['id'],
        name: item['name'],
        price: item['price'],
        quantity: item['quantity'],
        imageUrl: item['imageUrl'],
      )));
      notifyListeners();
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = jsonEncode(_items.map((item) => {
      'id': item.id,
      'name': item.name,
      'price': item.price,
      'quantity': item.quantity,
      'imageUrl': item.imageUrl,
    }).toList());
    await prefs.setString('cart', cartJson);
  }
}