class Product {
  final int id;
  final String name;
  final String brand;
  final double price;
  final String category;
  final String description;
  final String image;

  // Ürün oluşturmak için kullanılan constructor
  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.category,
    required this.description,
    required this.image,
  });

  // JSON verisini Product nesnesine dönüştürür
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      brand: json['brand'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      description: json['description'],
      image: json['image'],
    );
  }

  // Product nesnesini JSON verisine dönüştürür
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      'category': category,
      'description': description,
      'image': image,
    };
  }
}