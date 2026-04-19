// import 'package:get/get.dart';
// import 'package:res_app/features/profile/logic/profile_service.dart';
// import '../data/models/user_model.dart';

// class ProfileController extends GetxController {
//   final ProfileService _service = ProfileService();

//   var isLoading = true.obs;
//   var user = Rxn<UserModel>();

//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfile();
//   }

//   Future<void> fetchProfile() async {
//     try {
//       isLoading.value = true;

//       final result = await _service.getProfile();

//       user.value = result;
//     } catch (e) {
//       Get.snackbar("Error", "فشل تحميل البيانات");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/profile/logic/profile_service.dart';
import '../data/models/user_model.dart';

class ProfileController extends GetxController {
  final ProfileService _service = ProfileService();

  var isLoading = true.obs;
  var isUpdating = false.obs;
  var user = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      final result = await _service.getProfile();
      user.value = result;
    } catch (e) {
      if (e.toString().contains('Unauthenticated') || e.toString().contains('401')) {
        GetStorage().erase();
        Get.offAllNamed(AppRoutes.login);
        Get.snackbar("تنبيه", "انتهت صلاحية الجلسة، قم بتسجيل الدخول مجدداً", 
            backgroundColor: Colors.orange, colorText: Colors.white);
      } else {
        Get.snackbar(
          "Error", 
          "فشل تحميل البيانات",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String restaurantName,
    File? logoFile,
  }) async {
    try {
      isUpdating.value = true;
      final success = await _service.updateProfile(
        name: name,
        email: email,
        phone: phone,
        restaurantName: restaurantName,
        logoFile: logoFile,
      );

      if (success) {
        await fetchProfile(); // Refresh data
        Get.back(); // Return to profile screen
        Get.snackbar(
          "Success", 
          "تم تحديث البيانات بنجاح",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      }
      return false;
    } catch (e) {
      String errorMessage = "فشل تحديث البيانات";
      if (e is Map) {
        // Handle Laravel validation errors
        errorMessage = e.values.map((v) => v.toString()).join('\n');
      } else {
        errorMessage = e.toString();
      }
      
      Get.snackbar(
        "Validation Error", 
        errorMessage,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
      );
      return false;
    } finally {
      isUpdating.value = false;
    }
  }
}