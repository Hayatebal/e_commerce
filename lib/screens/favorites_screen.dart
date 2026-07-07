import 'package:flutter/material.dart';

import '../product_repository.dart';
import 'product_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<String>>(
      valueListenable: ProductRepository.instance.favoriteIds,
      builder: (context, favorites, _) {
        final products = ProductRepository.instance.getFavorites();
        if (products.isEmpty) {
          return const Center(child: Text('No favorites yet'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(product.image, width: 56, height: 56, fit: BoxFit.cover),
                ),
                title: Text(product.name),
                subtitle: Text(product.price),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product))),
              ),
            );
          },
        );
      },
    );
  }
}
