import 'category_model.dart';

class MealModel {
  final int id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final bool isAvailable;
  final String imageUrl;
  final CategoryModel? category;

  MealModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.isAvailable,
    required this.imageUrl,
    this.category,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    String rawUrl = json['image_url'] ?? json['imageUrl'] ?? json['image'] ?? '';
    if (rawUrl.startsWith('http://') && rawUrl.contains('trycloudflare.com')) {
      rawUrl = rawUrl.replaceFirst('http://', 'https://');
    }

    return MealModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? 'Unknown',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      discountPrice: double.tryParse(json['discount_price']?.toString() ?? ''),
      isAvailable: json['available'] == 1 || json['available'] == true || json['available'] == '1',
      imageUrl: rawUrl,
      category: json['category'] != null ? CategoryModel.fromJson(json['category']) : null,
    );
  }

  MealModel copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    bool? isAvailable,
    String? imageUrl,
    CategoryModel? category,
  }) {
    return MealModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
    );
  }
}