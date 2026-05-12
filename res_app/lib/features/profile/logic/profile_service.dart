import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart'; // تأكد من استيراد هذه المكتبة
import 'package:get_storage/get_storage.dart';
import 'package:res_app/features/profile/data/models/user_model.dart';
import 'package:res_app/core/constants/app_constants.dart';

class ProfileService {
  late Dio _dio;
  final box = GetStorage();

  ProfileService() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    // تجاوز فحص شهادة الأمان لروابط Cloudflare
    _dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    );
  }

  Future<UserModel> getProfile() async {
    final token = box.read('token');
    print("🚀 جاري الاتصال بـ: ${Endpoints.getProfile}");

    try {
      final response = await _dio.get(
        Endpoints.getProfile,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
          // هذه تجبر Dio على إعطائنا الرد حتى لو كان هناك خطأ من السيرفر
          validateStatus: (status) => status! < 500,
        ),
      );

      print("✅ رد السيرفر الحقيقي: ${response.data}");

      if (response.data != null && response.data['status'] == true) {
        return UserModel.fromJson(response.data['data']);
      } else {
        throw Exception("البيانات غير صحيحة");
      }
    } on DioException catch (e) {
      // هنا سنعرف السبب الحقيقي
      print("❌ نوع خطأ Dio: ${e.type}");
      print("❌ رسالة الخطأ: ${e.message}");
      print("❌ الرد (إن وجد): ${e.response?.data}");
      rethrow;
    }
  }
}
