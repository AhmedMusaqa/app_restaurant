import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/category_model.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}
class CategoryLoading extends CategoryState {}
class CategoryLoaded extends CategoryState {
  final List<CategoryModel> categories;
  CategoryLoaded(this.categories);
}
class CategoryError extends CategoryState {
  final String message;
  CategoryError(this.message);
}
class CategoryActionLoading extends CategoryState {
  final List<CategoryModel> categories;
  CategoryActionLoading(this.categories);
}

class CategoryCubit extends Cubit<CategoryState> {
  final MenuService _menuService;

  CategoryCubit(this._menuService) : super(CategoryInitial());

  Future<void> fetchCategories() async {
    emit(CategoryLoading());
    try {
      final categories = await _menuService.getCategories();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> addCategory({required String name, File? imageFile}) async {
    final currentState = state;
    List<CategoryModel> currentList = [];
    if (currentState is CategoryLoaded) currentList = currentState.categories;
    if (currentState is CategoryActionLoading) currentList = currentState.categories;

    emit(CategoryActionLoading(currentList));
    try {
      final newCategory = await _menuService.createCategory(name: name, imageFile: imageFile);
      emit(CategoryLoaded([...currentList, newCategory]));
    } catch (e) {
      emit(CategoryError(e.toString()));
      // Recover to previous list
      emit(CategoryLoaded(currentList));
    }
  }

  Future<void> updateCategory({required int id, required String name, File? imageFile}) async {
    final currentState = state;
    List<CategoryModel> currentList = [];
    if (currentState is CategoryLoaded) currentList = currentState.categories;
    if (currentState is CategoryActionLoading) currentList = currentState.categories;

    emit(CategoryActionLoading(currentList));
    try {
      final updatedCategory = await _menuService.updateCategory(id: id, name: name, imageFile: imageFile);
      final newList = currentList.map((c) => c.id == id ? updatedCategory : c).toList();
      emit(CategoryLoaded(newList));
    } catch (e) {
      emit(CategoryError(e.toString()));
      emit(CategoryLoaded(currentList));
    }
  }

  Future<void> deleteCategory(int id) async {
    final currentState = state;
    List<CategoryModel> currentList = [];
    if (currentState is CategoryLoaded) currentList = currentState.categories;
    if (currentState is CategoryActionLoading) currentList = currentState.categories;

    emit(CategoryActionLoading(currentList));
    try {
      await _menuService.deleteCategory(id);
      final newList = currentList.where((c) => c.id != id).toList();
      emit(CategoryLoaded(newList));
    } catch (e) {
      emit(CategoryError(e.toString()));
      emit(CategoryLoaded(currentList));
    }
  }
}
