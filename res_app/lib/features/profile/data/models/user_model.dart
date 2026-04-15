class UserModel {
  final String name;
  final String email;
  final String phone;
  final String? profileImage;
  final RestaurantModel? restaurant;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    this.profileImage,
    this.restaurant,
  });

  // تحويل البيانات القادمة من Laravel (JSON) إلى Object في Flutter
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profile_image'],
      restaurant: json['restaurant'] != null 
          ? RestaurantModel.fromJson(json['restaurant']) 
          : null,
    );
  }

  // الدالة التي كانت مفقودة وتسبب الخطأ في UserService
  // تحويل الـ Object إلى JSON لإرساله للسيرفر عند التحديث
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      // نرسل البيانات الأساسية التي يحتاجها السيرفر للتحديث
    };
  }
}

class RestaurantModel {
  final String? name;
  final String? location;
  final String? category;
  final String? status;

  RestaurantModel({
    this.name,
    this.location,
    this.category,
    this.status,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      name: json['name'],
      location: json['location'],
      category: json['category'],
      status: json['status'],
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