import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';

// ─────────────────────────────── States ────────────────────────────────────

abstract class MenuState {}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuEmpty extends MenuState {}

class MenuLoaded extends MenuState {
  final List<MealModel> meals;
  MenuLoaded(this.meals);
}

class MenuError extends MenuState {
  final String message;
  MenuError(this.message);
}

class MenuSuccess extends MenuState {}

class MenuActionLoading extends MenuState {
  final List<MealModel> meals; // keep previous list visible during action
  MenuActionLoading(this.meals);
}

// ─────────────────────────────── Cubit ─────────────────────────────────────

class MenuCubit extends Cubit<MenuState> {
  final MenuService _service;

  MenuCubit(this._service) : super(MenuInitial());

  List<MealModel> _allMeals = [];

  // ─────────────────────── Fetch ───────────────────────────────────────────
  Future<void> fetchMenu({int? categoryId}) async {
    emit(MenuLoading());
    try {
      _allMeals = await _service.getMeals(categoryId: categoryId);
      _emitMeals();
    } catch (e) {
      emit(MenuError('فشل تحميل قائمة الوجبات. تحقق من اتصالك.'));
    }
  }

  // ─────────────────────── Create ──────────────────────────────────────────
  Future<bool> addMeal({
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required int categoryId,
    File? imageFile,
  }) async {
    final prevMeals = List<MealModel>.from(_allMeals);
    emit(MenuActionLoading(prevMeals));
    try {
      final newMeal = await _service.createMeal(
        name:             name,
        description:      description,
        price:            price,
        discountPrice:    discountPrice,
        mealCategoryId:   categoryId,
        imageFile:        imageFile,
      );
      _allMeals.insert(0, newMeal);
      // Re-fetch to ensure sync (e.g. if back-end transforms data)
      await fetchMenu();
      emit(MenuSuccess());
      return true;
    } catch (e) {
      emit(MenuError(e.toString()));
      return false;
    }
  }

  // ─────────────────────── Update ──────────────────────────────────────────
  Future<bool> updateMeal({
    required dynamic id,
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required int categoryId,
    File? imageFile,
  }) async {
    final prevMeals = List<MealModel>.from(_allMeals);
    emit(MenuActionLoading(prevMeals));
    try {
      final updated = await _service.updateMeal(
        id:             id,
        name:           name,
        description:    description,
        price:          price,
        discountPrice:  discountPrice,
        mealCategoryId: categoryId,
        imageFile:      imageFile,
      );
      final idx = _allMeals.indexWhere((m) => m.id.toString() == id.toString());
      if (idx != -1) _allMeals[idx] = updated;
      
      await fetchMenu();
      emit(MenuSuccess());
      return true;
    } catch (e) {
      emit(MenuError(e.toString()));
      return false;
    }
  }

  // ─────────────────── Toggle availability ─────────────────────────────────
  Future<void> toggleAvailability(dynamic mealId, bool currentStatus) async {
    // 1. Optimistic UI update
    final idx = _allMeals.indexWhere((m) => m.id.toString() == mealId.toString());
    if (idx != -1) {
      _allMeals[idx] = _allMeals[idx].copyWith(isAvailable: currentStatus);
      _emitMeals();
    }

    // 2. Sync with server — revert on failure
    try {
      await _service.toggleAvailability(mealId);
    } catch (_) {
      // Revert
      if (idx != -1) {
        _allMeals[idx] = _allMeals[idx].copyWith(isAvailable: !currentStatus);
        _emitMeals();
      }
      emit(MenuError('تعذّر تحديث الحالة على الخادم.'));
    }
  }

  // ─────────────────────── Delete ──────────────────────────────────────────
  Future<void> deleteMeal(dynamic id) async {
    final prevLenth = _allMeals.length;
    _allMeals.removeWhere((m) => m.id.toString() == id.toString());
    _emitMeals();

    try {
      await _service.deleteMeal(id);
    } catch (_) {
      // Restore deleted meal by re-fetching if optimistic delete failed
      if (_allMeals.length != prevLenth) fetchMenu();
      emit(MenuError('تعذّر حذف الوجبة. حاول مجدداً.'));
    }
  }

  // ─────────────────────── Helper ──────────────────────────────────────────
  void _emitMeals() {
    if (_allMeals.isEmpty) {
      emit(MenuEmpty());
    } else {
      emit(MenuLoaded(List.from(_allMeals)));
    }
  }
}