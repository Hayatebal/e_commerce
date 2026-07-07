import 'package:flutter/material.dart';

import '../orders.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    Orders.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Order>>(
      valueListenable: Orders.instance.list,
      builder: (context, orders, _) {
        if (orders.isEmpty) return const Center(child: Text('No orders yet'));
        return ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final o = orders[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ExpansionTile(
                title: Text('Order ${o.id}'),
                subtitle: Text('Status: ${o.status}'),
                children: [
                  ...o.items.map((it) => ListTile(
                        leading: Image.network(it['image'] as String, width: 48, height: 48, fit: BoxFit.cover),
                        title: Text(it['name'] as String),
                        trailing: Text(it['price'] as String),
                      )),
                  const SizedBox(height: 8),
                  if (o.status == 'pending')
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Row(
                        children: [
                          ElevatedButton(
                            onPressed: () => Orders.instance.updateStatus(o.id, 'delivered'),
                            child: const Text('Mark delivered'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
