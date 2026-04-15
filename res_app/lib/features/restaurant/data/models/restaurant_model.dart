class RestaurantModel {
  final String name;
  final String location;
  final String category;
  final String status;

  RestaurantModel({
    required this.name,
    required this.location,
    required this.category,
    required this.status,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      category: json['category'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'category': category,
      'status': status,
    };
  }
}