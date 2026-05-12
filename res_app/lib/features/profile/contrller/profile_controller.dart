import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/features/profile/data/profile_service.dart';
import '../data/models/user_model.dart';

class ProfileController extends GetxController {
  final ProfileService _service = ProfileService();

  var isLoading = true.obs;
  var isUpdating = false.obs;
  var user = Rxn<UserModel>();
  var pickedImage = Rxn<File>();
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      final result = await _service.fetchProfile();
      user.value = result;
    } catch (e) {
      Get.snackbar(
        "Error", 
        "فشل تحميل البيانات",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      pickedImage.value = File(image.path);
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