import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:res_app/features/profile/data/models/user_model.dart';
import 'package:res_app/core/constants/app_constants.dart';

class ProfileService {
  final box = GetStorage();

  Future<Map<String, String>> _getHeaders() async {
    final token = box.read('token');
    return {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
  }

  Future<UserModel> fetchProfile() async {
    final response = await http.get(
      Uri.parse(Endpoints.getProfile),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == true) {
        return UserModel.fromJson(data['data']);
      }
    }
    throw Exception('Failed to load profile');
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String restaurantName,
    File? logoFile,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(Endpoints.updateProfile));
    
    request.headers.addAll(await _getHeaders());
    
    request.fields['name'] = name;
    request.fields['email'] = email;
    request.fields['phone'] = phone;
    request.fields['restaurant_name'] = restaurantName;

    if (logoFile != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'logo',
        logoFile.path,
      ));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['status'] == true;
    } else if (response.statusCode == 422) {
      final data = json.decode(response.body);
      throw data['errors'] ?? 'Validation error';
    } else {
      throw Exception('Failed to update profile');
    }
  }
}
