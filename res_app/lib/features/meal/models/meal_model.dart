class MealModel {
  final String id;
  final String name;
  final double price;
  final String image;

  MealModel({
    required this.id,
    required this.name,
    required this.price,
    this.image = "",
  });

  // لعمل نسخة معدلة من الوجبة بسهولة
  MealModel copyWith({String? name, double? price, String? image}) {
    return MealModel(
      id: this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }
}