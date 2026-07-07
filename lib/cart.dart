import 'package:flutter/foundation.dart';

class Cart {
  Cart._private();
  static final Cart instance = Cart._private();

  final List<Map<String, dynamic>> items = [];
  final ValueNotifier<int> count = ValueNotifier<int>(0);

  void add(Map<String, dynamic> product) {
    items.add(product);
    count.value = items.length;
  }

  void removeAt(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
      count.value = items.length;
    }
  }

  void removeItem(Map<String, dynamic> product) {
    items.remove(product);
    count.value = items.length;
  }

  double get total {
    double sum = 0.0;
    for (final it in items) {
      final p = (it['price'] as String).replaceAll(RegExp(r'[^0-9\.]'), '');
      sum += double.tryParse(p) ?? 0.0;
    }
    return sum;
  }

  void clear() {
    items.clear();
    count.value = 0;
  }
}
