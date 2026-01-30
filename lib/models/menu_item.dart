class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? imageUrl;
  final bool isAvailable;
  final List<String> allergens;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required double price,
    required this.category,
    this.imageUrl,
    this.isAvailable = true,
    this.allergens = const [],
  }) : price = price {
    if (price < 0) {
      throw ArgumentError('Price cannot be negative');
    }
  }

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    bool? isAvailable,
    List<String>? allergens,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      allergens: allergens ?? this.allergens,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'allergens': allergens,
    };
  }

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    // Validate required fields
    if (json['id'] == null || json['id'] is! String) {
      throw FormatException('Invalid or missing id');
    }
    if (json['name'] == null || json['name'] is! String) {
      throw FormatException('Invalid or missing name');
    }
    if (json['description'] == null || json['description'] is! String) {
      throw FormatException('Invalid or missing description');
    }
    if (json['category'] == null || json['category'] is! String) {
      throw FormatException('Invalid or missing category');
    }
    
    // Validate and parse price
    final priceValue = json['price'];
    if (priceValue == null || priceValue is! num) {
      throw FormatException('Invalid or missing price');
    }
    final price = priceValue.toDouble();
    if (price < 0) {
      throw FormatException('Price cannot be negative');
    }
    
    return MenuItem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: price,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? true,
      allergens: (json['allergens'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }
}
