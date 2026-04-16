import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'cart_manager.dart';

class Order {
  final Set<int> selectedSegment;
  final TimeOfDay? selectedTime;
  final DateTime? selectedDate;
  final String name;
  final List<CartItem> items;

  Order({
    required this.selectedSegment,
    required this.selectedTime,
    required this.selectedDate,
    required this.name,
    required this.items,
  });


  String getFormattedOrderInfo() {
    final dateStr = selectedDate != null 
        ? DateFormat('yyyy-MM-dd').format(selectedDate!) 
        : 'No date';
    final timeStr = selectedTime != null 
        ? '${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}' 
        : 'No time';
    final type = selectedSegment.contains(0) ? 'Delivery' : 'Pickup';
    
    return '$type at $timeStr on $dateStr';
  }
}

class OrderManager extends ChangeNotifier {
  final List<Order> _orders = [];

  OrderManager() {
    _loadOrders();
  }

  List<Order> get orders => List.unmodifiable(_orders);

  int get totalOrders => _orders.length;

  void addOrder(Order order) {
    _orders.add(order);
    _saveOrders();
    notifyListeners();
  }

  Future<void> _loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = prefs.getString('orders');
    if (ordersJson != null) {
      final List<dynamic> ordersList = jsonDecode(ordersJson);
      _orders.clear();
      _orders.addAll(ordersList.map((order) => Order(
        selectedSegment: Set<int>.from(order['selectedSegment']),
        selectedTime: order['selectedTime'] != null ? TimeOfDay(
          hour: order['selectedTime']['hour'],
          minute: order['selectedTime']['minute'],
        ) : null,
        selectedDate: order['selectedDate'] != null ? DateTime.parse(order['selectedDate']) : null,
        name: order['name'],
        items: (order['items'] as List<dynamic>).map((item) => CartItem(
          id: item['id'],
          name: item['name'],
          price: item['price'],
          quantity: item['quantity'],
          imageUrl: item['imageUrl'],
        )).toList(),
      )));
      notifyListeners();
    }
  }

  Future<void> _saveOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = jsonEncode(_orders.map((order) => {
      'selectedSegment': order.selectedSegment.toList(),
      'selectedTime': order.selectedTime != null ? {
        'hour': order.selectedTime!.hour,
        'minute': order.selectedTime!.minute,
      } : null,
      'selectedDate': order.selectedDate?.toIso8601String(),
      'name': order.name,
      'items': order.items.map((item) => {
        'id': item.id,
        'name': item.name,
        'price': item.price,
        'quantity': item.quantity,
        'imageUrl': item.imageUrl,
      }).toList(),
    }).toList());
    await prefs.setString('orders', ordersJson);
  }
}