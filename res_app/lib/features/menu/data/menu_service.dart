import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:res_app/core/constants/app_constants.dart';
import 'models/category_model.dart';
import 'models/meal_model.dart';

class MenuService {
  final box = GetStorage();

  Future<Map<String, String>> _getHeaders() async {
    final token = box.read('token');
    return {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
  }

  // Categories
  Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.get(
      Uri.parse(Endpoints.categories),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == true) {
        return (data['data'] as List).map((c) => CategoryModel.fromJson(c)).toList();
      }
    }
    throw Exception('Failed to load categories');
  }

  Future<bool> addCategory({required String name, File? image}) async {
    var request = http.MultipartRequest('POST', Uri.parse(Endpoints.categories));
    request.headers.addAll(await _getHeaders());
    request.fields['name'] = name;

    if (image != null) {
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    return response.statusCode == 200 || response.statusCode == 201;
  }

  // Meals
  Future<List<MealModel>> fetchMeals({int? categoryId}) async {
    String url = Endpoints.meals;
    if (categoryId != null && categoryId != 0) {
      url += "?category_id=$categoryId";
    }

    final response = await http.get(
      Uri.parse(url),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      print('📦 RAW BACKEND RESPONSE: ${response.body}');
      final data = json.decode(response.body);
      if (data['status'] == true) {
        return (data['data'] as List).map((m) => MealModel.fromJson(m)).toList();
      }
    }
    throw Exception('Failed to load meals');
  }

  Future<bool> saveMeal({
    int? id,
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required int categoryId,
    File? image,
  }) async {
    String url = id == null ? Endpoints.meals : "${Endpoints.meals}/$id";
    var request = http.MultipartRequest('POST', Uri.parse(url)); // POST for both due to multipart
    request.headers.addAll(await _getHeaders());

    request.fields['name'] = name;
    request.fields['description'] = description;
    request.fields['price'] = price.toString();
    if (discountPrice != null) {
      request.fields['discount_price'] = discountPrice.toString();
    }
    request.fields['meal_category_id'] = categoryId.toString();

    if (image != null) {
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else if (response.statusCode == 422) {
      final data = json.decode(response.body);
      throw data['errors'] ?? 'Validation error';
    }
    return false;
  }

  Future<bool> toggleMealAvailability(int id) async {
    final response = await http.patch(
      Uri.parse("${Endpoints.meals}/$id/toggle-availability"),
      headers: await _getHeaders(),
    );
    return response.statusCode == 200;
  }

  Future<bool> deleteMeal(int id) async {
    final response = await http.delete(
      Uri.parse("${Endpoints.meals}/$id"),
      headers: await _getHeaders(),
    );
    return response.statusCode == 200;
  }
}
