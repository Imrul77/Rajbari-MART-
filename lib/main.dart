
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'White Polo T-Shirt',
      'price': '৳550',
      'icon': Icons.checkroom,
    },
    {
      'name': 'Beige Polo T-Shirt',
      'price': '৳550',
      'icon': Icons.checkroom,
    },
    {
      'name': '3 Polo T-Shirts Pack',
      'price': '৳999',
      'icon': Icons.shopping_bag,
    },
    {
      'name': 'Green T-Shirt',
      'price': '৳390',
      'icon': Icons.checkroom,
    },
    {
      'name': 'Black Polo T-Shirt',
      'price': '৳550',
      'icon': Icons.checkroom,
    },
    {
      'name': 'শৈশবের স্মৃতি কটকটি',
      'price': 'COMING SOON',
      'icon': Icons.cake,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              padding: const EdgeInsets.all(24),
              color: const Color(0xFFEAF3FF),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to RAJBARI MART',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0755A5),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'RAJBARI MART আপনার পছন্দের কেনাকাটা, এখন আরও সহজ!',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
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
                childAspectRatio: 0.95,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  elevation: 2,
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          product['icon'] as IconData,
                          size: 55,
                          color: const Color(0xFF0755A5),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          product['name'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product['price'] as String,
                          style: const TextStyle(
                            color: Color(0xFF0755A5),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
