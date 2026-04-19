// class UserModel {
//   final String name;
//   final String email;
//   final String phone;
//   final String? profileImage;
//   final RestaurantModel? restaurant;

//   UserModel({
//     required this.name,
//     required this.email,
//     required this.phone,
//     this.profileImage,
//     this.restaurant,
//   });

//   // تحويل البيانات القادمة من Laravel (JSON) إلى Object في Flutter
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       phone: json['phone'] ?? '',
//       profileImage: json['profile_image'],
//       restaurant: json['restaurant'] != null 
//           ? RestaurantModel.fromJson(json['restaurant']) 
//           : null,
//     );
//   }

//   // الدالة التي كانت مفقودة وتسبب الخطأ في UserService
//   // تحويل الـ Object إلى JSON لإرساله للسيرفر عند التحديث
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'email': email,
//       'phone': phone,
//       // نرسل البيانات الأساسية التي يحتاجها السيرفر للتحديث
//     };
//   }
// }

// class RestaurantModel {
//   final String? name;
//   final String? location;
//   final String? category;
//   final String? status;

//   RestaurantModel({
//     this.name,
//     this.location,
//     this.category,
//     this.status,
//   });

//   factory RestaurantModel.fromJson(Map<String, dynamic> json) {
//     return RestaurantModel(
//       name: json['name'],
//       location: json['location'],
//       category: json['category'],
//       status: json['status'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'location': location,
//       'category': category,
//       'status': status,
//     };
//   }
// }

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