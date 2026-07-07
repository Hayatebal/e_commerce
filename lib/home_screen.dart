import 'package:flutter/material.dart';

import 'cart.dart';
import 'product_repository.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/category_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/profile_screen.dart';

class ArtCommerceHome extends StatefulWidget {
  const ArtCommerceHome({super.key});

  @override
  State<ArtCommerceHome> createState() => _ArtCommerceHomeState();
}

class _ArtCommerceHomeState extends State<ArtCommerceHome> {
  int _selectedIndex = 0;
  static const _pageCount = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F3EA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF8F00),
        foregroundColor: Colors.white,
        title: const Text('BALILA-ON', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          const Icon(Icons.search),
          const SizedBox(width: 12),
          // shopping cart button with count
          const _CartAppBarButton(),
          const SizedBox(width: 12),
        ],
      ),
      body: _selectedIndex == 0
          ? const HomeContent()
          : _selectedIndex == 1
              ? const CategoriesScreen()
              : _selectedIndex == 2
                  ? const OrdersScreen()
                  : _selectedIndex == 3
                      ? const FavoritesScreen()
                      : const ProfileScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex.clamp(0, _pageCount - 1),
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.category_outlined), label: 'Categories'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['Paints', 'Brushes', 'Canvas', 'Sketchbooks', 'Tools', 'Paper'];
    final products = ProductRepository.instance.products;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Image.network(
                'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQ1FiKFGU7xUGJWuqhGr2YHdMyYZMnjhDbMX_BpAAn1iRO2wKHX',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                height: 200,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black54, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    const Text(
                      'Find your next masterpiece',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Premium art materials with fast shipping and creator-friendly prices.',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.explore_outlined),
                      label: const Text('Shop now'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.deepOrange),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search products',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categories
              .map(
                (category) => ActionChip(
                  label: Text(category),
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CategoryScreen(category: category))),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Top Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('See all', style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product))),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        product.image,
                        height: 90,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.tag,
                      style: const TextStyle(fontSize: 12, color: Colors.deepOrange, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(product.price, style: const TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          onPressed: () {
                            Cart.instance.add({
                              'name': product.name,
                              'price': product.price,
                              'image': product.image,
                            });
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
                          },
                          icon: const Icon(Icons.add_circle, color: Colors.deepOrange),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: const [
              Icon(Icons.local_shipping, color: Colors.white),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Free shipping on orders above \₱100 and daily flash deals for creators.',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CartAppBarButton extends StatelessWidget {
  const _CartAppBarButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Cart.instance;
    return ValueListenableBuilder<int>(
      valueListenable: cart.count,
      builder: (context, count, _) {
        return Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
              icon: const Icon(Icons.shopping_cart_outlined),
            ),
            if (count > 0)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                  constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                  child: Text(count.toString(), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
          ],
        );
      },
    );
  }
}
