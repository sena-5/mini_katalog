/// Katalogdaki bir ürünü temsil eden model sınıfı.
///
/// JSON verisi [Product.fromJson] ile nesneye dönüştürülür,
/// [toJson] ile tekrar JSON'a çevrilebilir.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.image,
    required this.description,
    this.specs = const {},
  });

  final int id;
  final String name;
  final String tagline;
  final String category;
  final double price;
  final double rating;
  final int stock;

  /// Ürün görselinin asset yolu (ör. `assets/images/telefon.png`).
  final String image;
  final String description;

  /// Teknik özellikler (ör. {"Ekran": "6,1 inç"}).
  final Map<String, String> specs;

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? const {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      category: json['category'] as String? ?? 'Diğer',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num? ?? 0).toDouble(),
      stock: json['stock'] as int? ?? 0,
      image: json['image'] as String,
      description: json['description'] as String? ?? '',
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'category': category,
    'price': price,
    'rating': rating,
    'stock': stock,
    'image': image,
    'description': description,
    'specs': specs,
  };

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
