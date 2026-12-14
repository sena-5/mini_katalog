class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String image;
  final String imageAsset;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.imageAsset,
    required this.specs,
  });

  /// Numeric price value parsed from formatted strings such as "$1,599".
  double get priceValue {
    final cleaned = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  /// Derives a simple category label used by the Discover filter bar.
  String get category {
    final lower = name.toLowerCase();
    if (lower.contains('iphone')) return 'iPhone';
    if (lower.contains('macbook') || lower.contains('imac')) return 'Mac';
    if (lower.contains('ipad')) return 'iPad';
    if (lower.contains('watch')) return 'Watch';
    if (lower.contains('vision')) return 'Vision';
    if (lower.contains('airpods') || lower.contains('homepod')) return 'Audio';
    return 'Other';
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    final imageUrl = (json['image'] ?? '').toString();
    final uri = Uri.tryParse(imageUrl);
    final fileName =
        (uri != null && uri.pathSegments.isNotEmpty) ? uri.pathSegments.last : '';

    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final parsedSpecs = rawSpecs.map(
      (key, value) => MapEntry(key.toString(), value.toString()),
    );

    return Product(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] ?? '').toString(),
      tagline: (json['tagline'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      price: (json['price'] ?? '\$0').toString(),
      currency: (json['currency'] ?? 'USD').toString(),
      image: imageUrl,
      imageAsset: fileName.isNotEmpty ? 'assets/images/$fileName' : '',
      specs: parsedSpecs,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'specs': specs,
    };
  }
}

class CartItem {
  final Product product;
  final int quantity;

  const CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.priceValue * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}
