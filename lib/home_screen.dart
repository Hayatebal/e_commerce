import 'package:flutter/material.dart';

class ArtCommerceHome extends StatefulWidget {
  const ArtCommerceHome({super.key});

  @override
  State<ArtCommerceHome> createState() => _ArtCommerceHomeState();
}

class _ArtCommerceHomeState extends State<ArtCommerceHome> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F3EA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF8F00),
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ArtMart', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Creative supplies', style: TextStyle(fontSize: 12)),
          ],
        ),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.shopping_cart_outlined),
          SizedBox(width: 12),
        ],
      ),
      body: _selectedIndex == 0
          ? const HomeContent()
          : Center(
              child: Text(
                _selectedIndex == 1 ? 'Discover fresh collections' : 'Your orders will appear here',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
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
    final categories = ['Sketchbooks', 'Paints', 'Brushes', 'Canvas', 'Markers', 'Tools'];
    final products = [
      {
        'name': 'Acrylic Starter Kit',
        'price': '\₱1050.00',
        'tag': 'Best seller',
        'image': 'https://www.chalkola.com/products/acrylic-paint-set-22ml-tubes-set-of-24',
      },
      {
        'name': 'Watercolor Set',
        'price': '\₱22.50',
        'tag': 'New',
        'image': 'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcT_c4kysKeFX9FmXqVl-y1iV05Eblbit0G_nspaNmY8J2nGO0RFMR6Jm2V6FDNAVtMN6FTU-kb_fKT4odTAb2I5gdqICGJO3Q',
      },
      {
        'name': 'Canvas Pack',
        'price': '\₱18.00',
        'tag': 'Hot deal',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbqgK8cT6zUpKtIMuxg0N0l_kq3ZjzOMa3Sfv4KsiyXEzU3tPcwY96f68&s=10',
      },
    ];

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
            hintText: 'Search paints, brushes, sketchbooks',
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
                (category) => Chip(
                  label: Text(category),
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Hot deals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
            return Container(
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
                      product['image'] as String,
                      height: 90,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    product['tag'] as String,
                    style: const TextStyle(fontSize: 12, color: Colors.deepOrange, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(product['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product['price'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Icon(Icons.add_circle, color: Colors.deepOrange),
                    ],
                  ),
                ],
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
                  'Free shipping on orders above \$50 and daily flash deals for creators.',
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
