
import 'package:flutter/material.dart';

void main() {
  runApp(const RajbariMartApp());
}

class RajbariMartApp extends StatelessWidget {
  const RajbariMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RAJBARI MART',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0755A5),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class Product {
  final String name;
  final String price;
  final String image;
  final bool comingSoon;

  const Product({
    required this.name,
    required this.price,
    required this.image,
    this.comingSoon = false,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const products = [
    Product(
      name: 'White Polo T-Shirt',
      price: '৳550',
      image: 'lib/white_polo.png',
    ),
    Product(
      name: 'Beige Polo T-Shirt',
      price: '৳550',
      image: 'lib/beige_polo.png',
    ),
    Product(
      name: '3 Polo T-Shirts Pack',
      price: '৳999',
      image: 'lib/three_polos.jpg',
    ),
    Product(
      name: 'Black Polo T-Shirt',
      price: '৳550',
      image: 'lib/black_polo.png',
    ),
    Product(
      name: 'শৈশবের স্মৃতি কটকটি',
      price: 'শীঘ্রই আসছে',
      image: 'lib/kottokti.png',
      comingSoon: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0755A5),
        foregroundColor: Colors.white,
        title: const Text(
          'RAJBARI MART',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              color: Colors.white,
              child: Column(
                children: [
                  Image.asset(
                    'lib/logo.png',
                    height: 85,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.store, size: 65),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'RAJBARI MART',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0755A5),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'আপনার পছন্দের কেনাকাটা, এখন আরও সহজ!',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 22, 16, 12),
              child: Text(
                'আমাদের পণ্যসমূহ',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return Card(
                  color: Colors.white,
                  clipBehavior: Clip.antiAlias,
                  elevation: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Image.asset(
                          product.image,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Text(
                              product.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              product.price,
                              style: TextStyle(
                                color: product.comingSoon
                                    ? Colors.deepOrange
                                    : const Color(0xFF0755A5),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
