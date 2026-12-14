import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ana sayfadan gönderilen ürün bilgilerini alır
    final product =
        ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Büyük ürün görseli
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                product.image,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              product.brand,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text('Kategori: ${product.category}'),

            const SizedBox(height: 16),

            Text(
              '${product.price.toStringAsFixed(0)} TL',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF98732C),
              ),
            ),

            const Divider(height: 32),

            const Text(
              'Ürün Açıklaması',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // Sepete ekleme butonu
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF171717),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
  Cart.add(product);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        '${product.name} sepete eklendi.',
      ),
      duration: const Duration(seconds: 2),
    ),
  );
},
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Sepete Ekle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}