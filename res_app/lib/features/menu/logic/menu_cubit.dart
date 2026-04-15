import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';

// --- States ---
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

// --- Cubit ---
class MenuCubit extends Cubit<MenuState> {
  // In a real app, you would inject your MenuRepository here
  // final MenuRepository _repository;
  // MenuCubit(this._repository) : super(MenuInitial());

  MenuCubit() : super(MenuInitial());

  // List to hold data locally for UI updates
  List<MealModel> _allMeals = [];

  /// Fetches all meals from the server
  void fetchMenu() async {
    emit(MenuLoading());
    try {
      // Simulate API Delay
      await Future.delayed(const Duration(seconds: 1));

      // This is dummy data. Once you have your API ready,
      // replace this with: _allMeals = await _repository.getMeals();
      _allMeals = [
        MealModel(
          id: "1",
          name: "Grilled Chicken Burger",
          price: 12.50,
          isAvailable: true,
          imageUrl: null,
        ),
        MealModel(
          id: "2",
          name: "Veggie Pasta",
          price: 10.00,
          isAvailable: false,
          imageUrl: null,
        ),
      ];

      if (_allMeals.isEmpty) {
        emit(MenuEmpty());
      } else {
        emit(MenuLoaded(_allMeals));
      }
    } catch (e) {
      emit(MenuError("Failed to load menu items. Please try again."));
    }
  }

  /// Toggles the availability of a specific meal
  void toggleAvailability(String mealId, bool currentStatus) async {
    try {
      // 1. Update the state locally for an instant UI feel (Optimistic Update)
      final index = _allMeals.indexWhere((m) => m.id == mealId);
      if (index != -1) {
        _allMeals[index] = _allMeals[index].copyWith(isAvailable: currentStatus);
        emit(MenuLoaded(List.from(_allMeals)));
      }

      // 2. Call the API in the background
      // await _repository.updateMealStatus(mealId, currentStatus);

    } catch (e) {
      // If the API fails, you could revert the change and show an error
      emit(MenuError("Could not update status on the server."));
    }
  }
}