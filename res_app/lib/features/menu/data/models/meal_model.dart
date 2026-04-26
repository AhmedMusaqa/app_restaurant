/// Unified MealModel — maps 1:1 to the Laravel MealResource API response.
/// Used throughout the `menu` feature (list, add, edit).
class MealModel {
  final dynamic id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final String? imageUrl; // absolute URL returned by MealResource (nullable)
  final bool isAvailable;
  final dynamic mealCategoryId;
  final dynamic restaurantId;

  const MealModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    this.imageUrl,
    required this.isAvailable,
    this.mealCategoryId,
    this.restaurantId,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id:             json['id'],
      name:           json['name']?.toString() ?? '',
      description:    json['description']?.toString() ?? '',
      // Robust number parsing: handles int, double, or String representations
      price:          _parseDouble(json['price']) ?? 0.0,
      discountPrice:  _parseDouble(json['discount_price']),
      // Backend returns absolute URL via MealResource — null means no image
      imageUrl:       json['image_url']?.toString(),
      // Robust bool parsing: handles true/false, 1/0, or "1"/"0" from backend
      isAvailable:    _parseBool(json['is_available']) ?? true,
      mealCategoryId: json['meal_category_id'],
      restaurantId:   json['restaurant_id'],
    );
  }

  /// Safely parses [value] to [double].
  /// Handles bool, int, double, and String representations (e.g. "12.5").
  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  /// Safely parses [value] to [bool].
  /// Handles actual booleans, integers (1/0), and strings ("1"/"0"/"true"/"false").
  static bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      final lower = value.toLowerCase();
      if (lower == 'true' || lower == '1') return true;
      if (lower == 'false' || lower == '0') return false;
    }
    return null;
  }

  MealModel copyWith({
    dynamic id,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    String? imageUrl,
    bool? isAvailable,
    dynamic mealCategoryId,
    dynamic restaurantId,
  }) {
    return MealModel(
      id:             id             ?? this.id,
      name:           name           ?? this.name,
      description:    description    ?? this.description,
      price:          price          ?? this.price,
      discountPrice:  discountPrice  ?? this.discountPrice,
      imageUrl:       imageUrl       ?? this.imageUrl,
      isAvailable:    isAvailable    ?? this.isAvailable,
      mealCategoryId: mealCategoryId ?? this.mealCategoryId,
      restaurantId:   restaurantId   ?? this.restaurantId,
    );
  }
}