import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../data/auth_service.dart';
import '../../../core/routes/app_routes.dart';

class AuthController extends GetxController {
  // جلب الخدمة التي تم حقنها في main
  final AuthService authService = Get.find<AuthService>();

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // Future<void> login(String email, String password) async {
  //   try {
  //     isLoading.value = true;
  //     errorMessage.value = '';

  //     final response = await authService.login(email, password);
      
  //     if (response != null) {
  //       // جلب اسم المستخدم للعرض في الرسالة
  //       String name = response['user']['name'] ?? "Owner";
        
  //       Get.offAllNamed(AppRoutes.home); 
        
  //       Get.snackbar(
  //         "Success",
  //         "Welcome back, $name",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.green,
  //         colorText: Colors.white,
  //       );
  //     } else {
  //       Get.snackbar(
  //         "Login Failed",
  //         "Please check your credentials",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //       );
  //     }
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> login(String email, String password) async {
  try {
    isLoading.value = true;
    errorMessage.value = '';

    final response = await authService.login(email, password);
    
    // 💡 أهم إضافة: طباعة الرد في الكونسول للتأكد من البيانات
    print("--- Login Response: $response ---");

    // نتحقق من وجود الرد وأن الحالة (status) صحيحة
    if (response != null && (response['status'] == true || response['status'] == 'success')) {
      
      // ✅ نجاح الدخول - الانتقال للشاشة الرئيسية
      Get.offAllNamed(AppRoutes.home); 
      
      Get.snackbar(
        "نجاح", 
        "تم تسجيل الدخول بنجاح",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      // ❌ فشل الدخول - عرض الرسالة القادمة من لارافل (مثل Invalid Credentials)
      String msg = response != null ? (response['message'] ?? "بيانات الدخول غير صحيحة") : "تعذر الاتصال بالسيرفر";
      
      Get.snackbar(
        "خطأ في الدخول",
        msg,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  } catch (e) {
    print("❌ Error during login: $e");
    Get.snackbar("خطأ", "حدث خطأ غير متوقع أثناء الاتصال");
  } finally {
    isLoading.value = false;
  }
}
}