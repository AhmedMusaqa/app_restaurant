import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_storage/get_storage.dart';
import 'package:res_app/core/constants/app_constants.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';

import 'package:res_app/features/menu/data/models/category_model.dart';

/// Service responsible for all Meal-related API calls.
/// Uses Dio with multipart/form-data for image uploads.
class MenuService {
  late final Dio _dio;
  final _box = GetStorage();

  MenuService() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        // Explicitly use the ResponseType enum value — never pass a String here.
        responseType: ResponseType.json,
      ),
    );

    // Allow Cloudflare / self-signed certs in development
    _dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    );
  }

  // ─────────────────────────── Token helper ───────────────────────────────
  Options get _authOptions => Options(
        headers: {
          'Authorization': 'Bearer ${_box.read('token')}',
          'Accept': 'application/json',
        },
        // Let us handle 4xx errors ourselves
        validateStatus: (status) => status != null && status < 500,
      );

  // ─────────────────────────── Fetch meals ───────────────────────────────
  /// Returns all meals for the authenticated restaurant (optionally filtered).
  Future<List<MealModel>> getMeals({int? categoryId}) async {
    final queryParams = <String, dynamic>{};
    if (categoryId != null && categoryId != 0) {
      queryParams['category_id'] = categoryId;
    }

    final response = await _dio.get(
      Endpoints.meals,
      queryParameters: queryParams,
      options: _authOptions,
    );

    _assertSuccess(response, 'getMeals');

    final List<dynamic> data = response.data['data'];
    return data.map((json) => MealModel.fromJson(json)).toList();
  }

  // ─────────────────────────── Create meal ───────────────────────────────
  /// Creates a new meal with optional image attachment.
  Future<MealModel> createMeal({
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required int mealCategoryId,
    File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'name':             name,
      'description':      description,
      'price':            price.toString(),
      'meal_category_id': mealCategoryId.toString(),
      if (discountPrice != null)
        'discount_price': discountPrice.toString(),
    });

    if (imageFile != null) {
      final fileName = _extractFileName(imageFile.path);
      formData.files.add(MapEntry(
        'image',
        await MultipartFile.fromFile(imageFile.path, filename: fileName),
      ));
    }

    final response = await _dio.post(
      Endpoints.meals,
      data: formData,
      options: _authOptions,
    );

    _assertSuccess(response, 'createMeal');
    return MealModel.fromJson(response.data['data']);
  }

  // ─────────────────────────── Update meal ───────────────────────────────
  /// Updates an existing meal. Laravel route uses POST + `_method=POST`
  /// because multipart doesn't support PUT natively in PHP.
  Future<MealModel> updateMeal({
    required dynamic id,
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required int mealCategoryId,
    File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'name':             name,
      'description':      description,
      'price':            price.toString(),
      'meal_category_id': mealCategoryId.toString(),
      if (discountPrice != null)
        'discount_price': discountPrice.toString(),
    });

    if (imageFile != null) {
      final fileName = _extractFileName(imageFile.path);
      formData.files.add(MapEntry(
        'image',
        await MultipartFile.fromFile(imageFile.path, filename: fileName),
      ));
    }

    // Backend uses POST /meals/{id} for multipart updates
    final response = await _dio.post(
      Endpoints.mealById(id),
      data: formData,
      options: _authOptions,
    );

    _assertSuccess(response, 'updateMeal');
    return MealModel.fromJson(response.data['data']);
  }

  // ──────────────────────── Toggle availability ──────────────────────────
  /// Flips a meal's availability on the server and returns the new status.
  Future<bool> toggleAvailability(dynamic id) async {
    final response = await _dio.patch(
      Endpoints.toggleMealAvailability(id),
      options: _authOptions,
    );

    _assertSuccess(response, 'toggleAvailability');
    // Robust bool parse: backend may return true/false, 1/0, or "1"/"0"
    return _parseBool(response.data['available']);
  }

  /// Safely parses [value] to [bool].
  /// Handles actual booleans, integers (1/0), and strings ("1"/"0"/"true"/"false").
  static bool _parseBool(dynamic value) {
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      final lower = value.toLowerCase();
      return lower == 'true' || lower == '1';
    }
    return false;
  }

  // ─────────────────────────── Delete meal ───────────────────────────────
  Future<void> deleteMeal(dynamic id) async {
    final response = await _dio.delete(
      Endpoints.mealById(id),
      options: _authOptions,
    );
    _assertSuccess(response, 'deleteMeal');
  }

  // ─────────────────────────── Categories ───────────────────────────────
  /// Returns a list of CategoryModel objects.
  Future<List<CategoryModel>> getCategories() async {
    final response = await _dio.get(
      Endpoints.categories,
      options: _authOptions,
    );
    _assertSuccess(response, 'getCategories');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }

  /// Create a new category.
  Future<CategoryModel> createCategory({
    required String name,
    File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'name': name,
    });

    if (imageFile != null) {
      final fileName = _extractFileName(imageFile.path);
      formData.files.add(MapEntry(
        'image',
        await MultipartFile.fromFile(imageFile.path, filename: fileName),
      ));
    }

    final response = await _dio.post(
      Endpoints.categories,
      data: formData,
      options: _authOptions,
    );

    _assertSuccess(response, 'createCategory');
    return CategoryModel.fromJson(response.data['data']);
  }

  /// Update a category.
  Future<CategoryModel> updateCategory({
    required int id,
    required String name,
    File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'name': name,
    });

    if (imageFile != null) {
      final fileName = _extractFileName(imageFile.path);
      formData.files.add(MapEntry(
        'image',
        await MultipartFile.fromFile(imageFile.path, filename: fileName),
      ));
    }

    final response = await _dio.post(
      '${Endpoints.categories}/$id',
      data: formData,
      options: _authOptions,
    );

    _assertSuccess(response, 'updateCategory');
    return CategoryModel.fromJson(response.data['data']);
  }

  /// Delete a category.
  Future<void> deleteCategory(int id) async {
    final response = await _dio.delete(
      '${Endpoints.categories}/$id',
      options: _authOptions,
    );
    _assertSuccess(response, 'deleteCategory');
  }

  // ─────────────────────────── Helpers ──────────────────────────────────
  void _assertSuccess(Response response, String method) {
    if (response.data == null) {
      throw Exception('[$method] Received empty response from server.');
    }

    // Handle non-JSON responses (e.g., HTML error pages from 500 errors)
    if (response.data is! Map) {
      throw Exception('[$method] Unexpected response format (not a JSON map). Status: ${response.statusCode}');
    }

    if (response.data['status'] != true) {
      final message = response.data['message'] ?? 'Unknown error';
      throw Exception('[$method] API error: $message');
    }
  }

  String _extractFileName(String path) {
    if (Platform.isWindows) return path.split('\\').last;
    return path.split('/').last;
  }
}
