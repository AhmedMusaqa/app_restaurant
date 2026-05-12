class UserModel {
  final String name;
  final String email;
  final String phone;
  final String? restaurantName;
  final String? logoUrl;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    this.restaurantName,
    this.logoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      restaurantName: json['restaurant_name'],
      logoUrl: json['logo_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'restaurant_name': restaurantName,
      'logo_url': logoUrl,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? restaurantName,
    String? logoUrl,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      restaurantName: restaurantName ?? this.restaurantName,
      logoUrl: logoUrl ?? this.logoUrl,
    );
  }
}