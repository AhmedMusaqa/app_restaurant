// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:res_app/core/constants/app_constants.dart';// تأكد من المسار الصحيح

// class AuthService {
//   final Dio _dio = Dio();
//   final box = GetStorage();

//   Future<dynamic> login(String email, String password) async {
//     try {
//       final response = await _dio.post(
//         Endpoints.login, // تم التصحيح: لا نجمع baseUrl مرة أخرى
//         data: {
//           'email': email,
//           'password': password,
//         },
//         options: Options(
//           responseType: ResponseType.plain, // حل مشكلة نصوص Cloudflare الزائدة
//           headers: {
//             'Accept': 'application/json',
//             'Content-Type': 'application/json',
//             'User-Agent': 'Mozilla/5.0', // يوهم Cloudflare أنه متصفح
//           },
//         ),
//       );

//       // تنظيف الاستجابة
//       String clean = response.data.toString()
//           .replaceAll(RegExp(r''), '')
//           .trim();

//       final data = jsonDecode(clean);

//       // التحقق من النجاح بناءً على هيكلة لارافل لديك
//       if (data['status'] == true || data['token'] != null) {
//         // حفظ البيانات
//         await box.write('token', data['token']);
//         await box.write('user', data['user']);
//         if (data['restaurant_id'] != null) {
//           await box.write('restaurant_id', data['restaurant_id']);
//         }
//         return data;
//       }
//       return null;
//     } on DioException catch (e) {
//       _handleError(e);
//       return null;
//     }
//   }

//   void _handleError(DioException e) {
//     if (e.response != null) {
//       String clean = e.response!.data.toString().replaceAll(RegExp(r''), '').trim();
//       print("❌ Server Error: $clean");
//     } else {
//       print("❌ Connection Error: ${e.message}");
//     }
//   }

//   bool isLoggedIn() => box.hasData('token');

//   void logout() {
//     box.erase();
//   }
// }
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:res_app/core/constants/app_constants.dart';

class AuthService {
  final Dio _dio = Dio();
  final box = GetStorage();

  Future<dynamic> login(String email, String password) async {
    try {
      final response = await _dio.post(
        Endpoints.login,
        data: {
          'email': email,
          'password': password,
        },
        options: Options(
          responseType: ResponseType.plain,
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'User-Agent': 'Mozilla/5.0',
          },
        ),
      );

      // ✅ تنظيف <!-- -->
      String clean = response.data.toString()
          .replaceAll(RegExp(r'<!--|-->'), '')
          .trim();

      final data = jsonDecode(clean);

      if (data['status'] == true || data['token'] != null) {
        await box.write('token', data['token']);
        await box.write('user', data['user']);

        if (data['restaurant_id'] != null) {
          await box.write('restaurant_id', data['restaurant_id']);
        }

        return data;
      }

      return null;
    } on DioException catch (e) {
      _handleError(e);
      return null;
    }
  }

  void _handleError(DioException e) {
    if (e.response != null) {
      String clean = e.response!.data.toString()
          .replaceAll(RegExp(r'<!--|-->'), '')
          .trim();

      print("❌ Server Error: $clean");
    } else {
      print("❌ Connection Error: ${e.message}");
    }
  }

  bool isLoggedIn() => box.hasData('token');

  void logout() {
    box.erase();
  }
}