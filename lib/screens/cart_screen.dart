import 'dart:convert';

import 'package:flutter/material.dart';

import '../cart.dart';
import '../orders.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Cart.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('BALILA-ON')),
      body: ValueListenableBuilder<int>(
        valueListenable: cart.count,
        builder: (context, _, __) {
          if (cart.items.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 760;
              final summary = Container(
                width: wide ? 320 : double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 12),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _SummaryRow(label: 'Subtotal', value: '\₱${cart.total.toStringAsFixed(2)}'),
                    const SizedBox(height: 12),
                    _SummaryRow(label: 'Discount (20%)', value: '-\₱${(cart.total * 0.2).toStringAsFixed(2)}'),
                    const SizedBox(height: 12),
                    const _SummaryRow(label: 'Delivery fee', value: '\₱55.00'),
                    const Divider(height: 32),
                    _SummaryRow(label: 'Total', value: '\₱${(cart.total * 0.8 + 55).toStringAsFixed(2)}', bold: true),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        await Orders.instance.addOrder(List.from(cart.items));
                        cart.clear();
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully')));
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Go to Checkout'),
                    ),
                  ],
                ),
              );

              final itemsList = ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return Dismissible(
                    key: ValueKey(jsonEncode(item)),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) {
                      cart.removeAt(index);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item removed')));
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.network(item['image'] as String, width: 72, height: 72, fit: BoxFit.cover),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  const SizedBox(height: 6),
                                  Text(item['price'] as String, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () {
                                cart.removeAt(index);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );

              if (wide) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: itemsList),
                      const SizedBox(width: 20),
                      summary,
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  Expanded(child: itemsList),
                  summary,
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[700], fontWeight: bold ? FontWeight.w700 : FontWeight.normal)),
        Text(value, style: TextStyle(fontSize: 14, fontWeight: bold ? FontWeight.w700 : FontWeight.normal)),
      ],
    );
  }
}
