import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/category_model.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
import 'package:res_app/core/constants/app_colors.dart';

class MenuController extends GetxController {
  final MenuService _service = MenuService();

  var isLoadingMeals = true.obs;
  var isLoadingCategories = true.obs;
  var meals = <MealModel>[].obs;
  var categories = <CategoryModel>[].obs;
  var selectedCategoryId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchMeals();
  }

  Future<void> fetchCategories() async {
    try {
      isLoadingCategories.value = true;
      final result = await _service.fetchCategories();
      categories.assignAll(result);
    } catch (e) {
      debugPrint("Error fetching categories: $e");
    } finally {
      isLoadingCategories.value = false;
    }
  }

  Future<void> fetchMeals() async {
    try {
      isLoadingMeals.value = true;
      final result = await _service.fetchMeals(
        categoryId: selectedCategoryId.value,
      );
      meals.assignAll(result);
    } catch (e) {
      print("MEAL_FETCH_ERROR: $e");
      Get.snackbar("Error", "فشل تحميل الوجبات", 
        backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoadingMeals.value = false;
    }
  }

  void selectCategory(int id) {
    selectedCategoryId.value = id;
    fetchMeals();
  }

  Future<void> toggleAvailability(int mealId) async {
    try {
      final success = await _service.toggleMealAvailability(mealId);
      if (success) {
        // Update local state for immediate feedback
        int index = meals.indexWhere((m) => m.id == mealId);
        if (index != -1) {
          final m = meals[index];
          meals[index] = m.copyWith(isAvailable: !m.isAvailable);
          meals.refresh();
        }
      }
    } catch (e) {
      Get.snackbar("Error", "فشل تحديث الحالة", 
        backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> deleteMeal(int mealId) async {
    Get.defaultDialog(
      title: "تأكيد الحذف",
      middleText: "هل أنت متأكد من حذف هذه الوجبة؟",
      backgroundColor: AppColors.backgroundBottom,
      titleStyle: const TextStyle(color: Colors.white),
      middleTextStyle: const TextStyle(color: Colors.white70),
      textConfirm: "حذف",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      onConfirm: () async {
        Get.back(); // Close dialog
        try {
          final success = await _service.deleteMeal(mealId);
          if (success) {
            meals.removeWhere((m) => m.id == mealId);
            Get.snackbar("Success", "تم حذف الوجبة بنجاح", 
              backgroundColor: Colors.green, colorText: Colors.white);
          }
        } catch (e) {
          Get.snackbar("Error", "فشل حذف الوجبة", 
            backgroundColor: Colors.red, colorText: Colors.white);
        }
      },
    );
  }
}
