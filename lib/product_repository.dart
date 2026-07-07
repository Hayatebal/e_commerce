import 'package:flutter/foundation.dart';

import 'models/product.dart';

class ProductRepository {
  ProductRepository._private();
  static final ProductRepository instance = ProductRepository._private();

  final products = <Product>[
    const Product(
      id: 'p1',
      name: 'Acrylic Starter Kit',
      price: '\₱1050.00',
      tag: 'Best seller',
      image: 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSqdEFTuDx7Bo0_yTWxqmZjUHh2aWk9JyMp86thW8Eyq2h2M5lh2B4PCTpeJCRVM4ZrOT1wU3hVsv82lgYVSuByI1eOUcUU00ZjgvUm1lMaVqOYPl0eqaHvFw',
      category: 'Paints',
      description: 'Complete acrylic kit with brushes, paints, and palette for beginner and pro artists.',
    ),
    const Product(
      id: 'p2',
      name: 'Watercolor Set',
      price: '\₱890.50',
      tag: 'New',
      image: 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcQnDatG6bARJLxWkamyvlUYUmeb3LQrWbDgGbW-sYTRuplIFL_vC_8Jy-GuJH9ZhgbYNbb2k5XLDYJSd_T029w2m3_GdN_QYib56voNTiNRWStMMYwCRf21',
      category: 'Paints',
      description: 'Premium watercolor paint set with vibrant pigments and travel-friendly packaging.',
    ),
    const Product(
      id: 'p3',
      name: 'Canvas Pack',
      price: '\₱1230.00',
      tag: 'Hot deal',
      image: 'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcTeLGqfViqGprmoZ6qAnqYKokCetQE4NHoYjCF8woEngy18QeIRWAoDeqHVH40BrJC1H2vgeLikWE7QbZ04GUBGADXopCv9_7Hqx0WoKfOPMMxcQ1DCGhCgGw',
      category: 'Canvas',
      description: 'Premium canvases in multiple sizes for painting and mixed media projects.',
    ),
    const Product(
      id: 'p4',
      name: 'Sketchbook Journal',
      price: '\₱420.00',
      tag: 'Trending',
      image: 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcR9o3S_e7RxlL3v0YI9iLJIxx8poCD2DfBN0tlBM_yCv3jB3Lun_GwFt4q38SAGkQZ1-0W-D8FPrsFWxlih8Yh9nD4tunKj76tNUsVl7-ZF2l4LnHVk5jj79Wc',
      category: 'Sketchbooks',
      description: 'Hardcover sketchbook with thick, bleed-resistant paper for drawing and ink work.',
    ),
    const Product(
      id: 'p5',
      name: 'Fine Liner Set',
      price: '\₱330.00',
      tag: 'Essential',
      image: 'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcT59d9DvASr8J1rv487RFFZoif6uMIbcWqMiHAaTDAqbUr_L3wZkxaDIhgacopezvN8m6yaSeGAXyiloETwtrgZGMVZkukNALtrX3wv51VBrYdNplKIyI5f9g',
      category: 'Tools',
      description: 'Archival fine liner set perfect for detailed sketches, illustrations, and planners.',
    ),
    const Product(
      id: 'p6',
      name: 'Brush Set',
      price: '\₱760.00',
      tag: 'Painter\'s pick',
      image: 'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcRrjiimJkxfBsi4OH10r0coZOI5cBmKXKyfor6vAjs-_K9G-jl-3E4JnUu4RyaCzRidHMws2XZXiEzgip5ZLF4XzKoJ9zVWc9GGJ33nF7w_kgukpf0UXTuU2-4',
      category: 'Brushes',
      description: 'Premium brush set for acrylic, watercolor, and oil painting with comfortable handles.',
    ),
    const Product(
      id: 'p7',
      name: 'Palette Knife Kit',
      price: '\₱520.00',
      tag: 'Creative',
      image: 'https://encrypted-tbn2.gstatic.com/shopping?q=tbn:ANd9GcRhy1V3bwkvxOjutoadFL_5tBV03oyk8BIVe3upcwodpq9oVm0zsyHvNYZRChUobYcWN457cPv7B0S9a6vVtxuVOllR2Uic',
      category: 'Tools',
      description: 'Durable palette knives for mixing paint, creating texture, and impasto effects.',
    ),
    const Product(
      id: 'p8',
      name: 'Artist Palette',
      price: '\₱210.00',
      tag: 'Must-have',
      image: 'https://static.vecteezy.com/system/resources/thumbnails/000/494/490/small_2x/palette_for_paints_02.jpg',
      category: 'Tools',
      description: 'Lightweight mixing palette with thumb hole for easy handling in studio and travel.',
    ),
    const Product(
      id: 'p9',
      name: 'Mixed Media Paper Pad',
      price: '\₱690.00',
      tag: 'Best value',
      image: 'https://down-ph.img.susercontent.com/file/sg-11134202-824i8-mppqua32rpj50b',
      category: 'Paper',
      description: 'Heavyweight mixed media pad designed for markers, watercolor, and collage work.',
    ),
    const Product(
      id: 'p10',
      name: 'Gouache Paint Set',
      price: '\₱980.00',
      tag: 'Vibrant',
      image: 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcRip54qQLjoT2JOoMyX12StEXNIckeiyn_oC1UyJQaPcqgtpykcrb1DH8Z9DXDG43TXrlDB_kQ2o5sc-zdLtH1sVn9WIJ_jdtepixs4cwgMo-mkZLjfTR_z',
      category: 'Paints',
      description: 'Rich gouache paint set ideal for opaque coverage and colorful illustrations.',
    ),
  ];

  final ValueNotifier<Set<String>> favoriteIds = ValueNotifier<Set<String>>({});

  List<Product> getFavorites() => products.where((p) => favoriteIds.value.contains(p.id)).toList();

  List<Product> byCategory(String category) => products.where((p) => p.category == category).toList();

  Product? findById(String id) => products.firstWhere((p) => p.id == id, orElse: () => products.first);

  void toggleFavorite(String productId) {
    final current = Set<String>.from(favoriteIds.value);
    if (current.contains(productId)) {
      current.remove(productId);
    } else {
      current.add(productId);
    }
    favoriteIds.value = current;
  }
}
