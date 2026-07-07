import 'package:flutter/material.dart';

import '../product_repository.dart';
import 'category_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = const ['Paints', 'Brushes', 'Canvas', 'Sketchbooks', 'Tools', 'Paper'];
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final category = categories[index];
        return Card(
          child: ListTile(
            title: Text(category),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CategoryScreen(category: category))),
          ),
        );
      },
    );
  }
}
