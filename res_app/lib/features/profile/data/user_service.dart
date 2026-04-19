// import 'package:dio/dio.dart';
// import 'package:res_app/features/profile/data/models/user_model.dart';

// class UserService {
//   final Dio _dio;
//   UserService(this._dio);

//   Future<UserModel> fetchProfile() async {
//     // Endpoint placeholder to be updated with your backend details
//     final response = await _dio.get('/owner/profile');
//     return UserModel.fromJson(response.data['data']);
//   }

//   Future<void> updateProfile(UserModel user) async {
//     await _dio.put('/owner/profile/update', data: user.toJson());
//   }
// }

import 'package:dio/dio.dart';
import 'package:res_app/features/profile/data/models/user_model.dart';

class UserService {
  final Dio _dio;
  UserService(this._dio);

  Future<UserModel> fetchProfile() async {
    // Endpoint placeholder to be updated with your backend details
    final response = await _dio.get('/owner/profile');
    return UserModel.fromJson(response.data['data']);
  }

  Future<void> updateProfile(UserModel user) async {
    await _dio.put('/owner/profile/update', data: user.toJson());
  }
}