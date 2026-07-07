import 'package:flutter/material.dart';

import '../models/product.dart';
import '../product_repository.dart';
import '../cart.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final isFavorite = ProductRepository.instance.favoriteIds.value.contains(product.id);
    return Scaffold(
      appBar: AppBar(
        title: const Text('BALILA-ON'),
        actions: [
          ValueListenableBuilder<Set<String>>(
            valueListenable: ProductRepository.instance.favoriteIds,
            builder: (context, favorites, _) {
              final favorite = favorites.contains(product.id);
              return IconButton(
                icon: Icon(favorite ? Icons.favorite : Icons.favorite_border),
                onPressed: () {
                  ProductRepository.instance.toggleFavorite(product.id);
                },
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(product.image, height: 300, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          Text(product.tag.toUpperCase(), style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(product.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(product.price, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(product.description, style: const TextStyle(fontSize: 16, height: 1.4)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Add to Cart'),
            onPressed: () {
              Cart.instance.add({
                'name': product.name,
                'price': product.price,
                'image': product.image,
              });
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
            },
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
          ),
        ],
      ),
    );
  }
}
