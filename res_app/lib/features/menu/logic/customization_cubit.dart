import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/menu/data/models/customization_model.dart';

abstract class CustomizationState {}
class CustomizationInitial extends CustomizationState {}
class CustomizationLoading extends CustomizationState {}
class CustomizationLoaded extends CustomizationState {
  final List<OptionGroupModel> groups;
  CustomizationLoaded(this.groups);
}
class CustomizationError extends CustomizationState {
  final String message;
  CustomizationError(this.message);
}

class CustomizationCubit extends Cubit<CustomizationState> {
  CustomizationCubit() : super(CustomizationInitial());

  void fetchCustomizations(String mealId) async {
    emit(CustomizationLoading());
    try {
      // API call via Dio would go here
      // For now, structure is ready for integration
      emit(CustomizationLoaded([]));
    } catch (e) {
      emit(CustomizationError("Failed to load options"));
    }
  }

  void toggleOptionAvailability(String optionId, bool status) {
    // Logic to call API and update UI state
  }
}