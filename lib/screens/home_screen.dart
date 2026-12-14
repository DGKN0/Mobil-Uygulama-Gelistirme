import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../models/cart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];
  bool isLoading = true;
  String? errorMessage;

  // Arama ve kategori değişkenleri
  String searchText = '';
  String selectedCategory = 'Tümü';

  final List<String> categories = [
    'Tümü',
    'Klasik',
    'Spor',
    'Dijital',
    'Lüks',
  ];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  // JSON dosyasından ürünleri okur
  Future<void> loadProducts() async {
    try {
      final String data = await rootBundle.loadString(
        'assets/data/products.json',
      );

      final List<dynamic> jsonList = jsonDecode(data);

      if (!mounted) return;

      setState(() {
        products = jsonList
            .map((item) => Product.fromJson(item))
            .toList();

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Ürünler yüklenemedi.';
        isLoading = false;
      });
    }
  }

  // Arama ve kategoriye göre ürünleri filtreler
  List<Product> get filteredProducts {
    return products.where((product) {
      final search = searchText.toLowerCase();

      final matchesSearch =
          product.name.toLowerCase().contains(search) ||
          product.brand.toLowerCase().contains(search);

      final matchesCategory =
          selectedCategory == 'Tümü' ||
          product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = filteredProducts;

    return Scaffold(
     appBar: AppBar(
  title: const Text('WatchWorld'),
  actions: [
    ValueListenableBuilder<int>(
      valueListenable: Cart.count,
      builder: (context, count, child) {
        return IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/cart');
          },
          icon: Badge(
            label: Text('$count'),
            isLabelVisible: count > 0,
            child: const Icon(Icons.shopping_cart),
          ),
        );
      },
    ),
  ],
),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                      child: Text(
                        'Saat Koleksiyonumuz',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Arama kutusu
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Marka veya model ara...',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    // Kategori filtreleri
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Row(
                        children: categories.map((category) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(category),
                              selected: selectedCategory == category,
                              onSelected: (selected) {
                                setState(() {
                                  selectedCategory = category;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // Görüntülenen ürün sayısı
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        '${visibleProducts.length} ürün',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    // Filtrelenen ürünleri gösterir
                    Expanded(
                      child: visibleProducts.isEmpty
                          ? const Center(
                              child: Text('Ürün bulunamadı.'),
                            )
                          : GridView.builder(
                              padding: const EdgeInsets.all(12),
                              itemCount: visibleProducts.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 0.75,
                              ),
                              itemBuilder: (context, index) {
                                return ProductCard(
                                  product: visibleProducts[index],
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/detail',
                                      arguments: visibleProducts[index],
                                    );
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}