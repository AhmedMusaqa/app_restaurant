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
  MenuCubit() : super(MenuInitial());

  List<MealModel> _allMeals = [];

  void fetchMenu() async {
    emit(MenuLoading());
    try {
      await Future.delayed(const Duration(seconds: 1));

      _allMeals = [
        MealModel(
          id: 1,
          name: "Grilled Chicken Burger",
          description: "Delicious grilled chicken burger",
          price: 12.50,
          isAvailable: true,
          imageUrl: "https://via.placeholder.com/150",
        ),
        MealModel(
          id: 2,
          name: "Veggie Pasta",
          description: "Fresh veggie pasta",
          price: 10.00,
          isAvailable: false,
          imageUrl: "https://via.placeholder.com/150",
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

  void toggleAvailability(int mealId, bool currentStatus) async {
    try {
      final index = _allMeals.indexWhere((m) => m.id == mealId);
      if (index != -1) {
        _allMeals[index] = _allMeals[index].copyWith(isAvailable: currentStatus);
        emit(MenuLoaded(List.from(_allMeals)));
      }
    } catch (e) {
      emit(MenuError("Could not update status on the server."));
    }
  }
}