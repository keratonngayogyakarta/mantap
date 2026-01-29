class Product {
  String id;
  String name;
  String price;
  String description;
  String? imageUrl;

  Product({
    this.id = '',
    required this.name,
    required this.price,
    required this.description,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json, String id) {
    return Product(
      id: id,
      name: json['name'] ?? '',
      price: json['price']?.toString() ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}