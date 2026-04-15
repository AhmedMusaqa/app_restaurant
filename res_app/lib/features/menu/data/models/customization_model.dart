class OptionGroupModel {
  final String id;
  final String name; // e.g., "Size", "Add-ons"
  final List<OptionItemModel> options;

  OptionGroupModel({required this.id, required this.name, required this.options});

  factory OptionGroupModel.fromJson(Map<String, dynamic> json) => OptionGroupModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    options: (json['options'] as List?)
        ?.map((e) => OptionItemModel.fromJson(e))
        .toList() ?? [],
  );
}

class OptionItemModel {
  final String id;
  final String name;
  final double price;
  final bool isAvailable;

  OptionItemModel({
    required this.id,
    required this.name,
    required this.price,
    this.isAvailable = true,
  });

  factory OptionItemModel.fromJson(Map<String, dynamic> json) => OptionItemModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    price: (json['price'] as num).toDouble(),
    isAvailable: json['is_available'] ?? true,
  );
}