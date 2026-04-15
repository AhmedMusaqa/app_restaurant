class MealModel {
  final String id;
  final String name;
  final double price;
  final bool isAvailable;
  final String? imageUrl;

  MealModel({
    required this.id,
    required this.name,
    required this.price,
    required this.isAvailable,
    this.imageUrl,
  });

  // ADD THIS METHOD TO FIX THE ERROR
  MealModel copyWith({
    String? id,
    String? name,
    double? price,
    bool? isAvailable,
    String? imageUrl,
  }) {
    return MealModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  // Also helpful for API integration later
  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      isAvailable: json['is_available'] ?? true,
      imageUrl: json['image_url'],
    );
  }
}