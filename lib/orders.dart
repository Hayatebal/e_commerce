import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Order {
  Order({required this.id, required this.items, required this.status});

  final String id;
  final List<Map<String, dynamic>> items;
  String status; // 'pending' | 'delivered'

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items,
        'status': status,
      };

  static Order fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        items: List<Map<String, dynamic>>.from(json['items'] as List<dynamic>),
        status: json['status'] as String,
      );
}

class Orders {
  Orders._private();
  static final Orders instance = Orders._private();

  final ValueNotifier<List<Order>> list = ValueNotifier<List<Order>>([]);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('orders');
    if (raw == null) return;
    final arr = jsonDecode(raw) as List<dynamic>;
    list.value = arr.map((e) => Order.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  }

  Future<String> addOrder(List<Map<String, dynamic>> items) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final order = Order(id: id, items: items, status: 'pending');
    final cur = List<Order>.from(list.value);
    cur.add(order);
    list.value = cur;
    await _save();
    return id;
  }

  Future<void> updateStatus(String id, String status) async {
    final cur = List<Order>.from(list.value);
    final idx = cur.indexWhere((o) => o.id == id);
    if (idx != -1) {
      cur[idx].status = status;
      list.value = cur;
      await _save();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(list.value.map((o) => o.toJson()).toList());
    await prefs.setString('orders', raw);
  }
}
