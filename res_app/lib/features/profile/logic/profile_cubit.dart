import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/user_model.dart';
import 'profile_service.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserModel user;
  ProfileLoaded(this.user);
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileService _profileService;

  ProfileCubit(this._profileService) : super(ProfileInitial());

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    try {
      final user = await _profileService.getProfile();
      emit(ProfileLoaded(user));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> toggleStatus() async {
    final currentState = state;
    if (currentState is! ProfileLoaded) return;

    final user = currentState.user;
    final oldStatus = user.restaurantStatus;
    // Optimistic Update: Toggle status locally before API call
    final newStatus = oldStatus == 'open' ? 'closed' : 'open';
    final updatedUser = user.copyWith(restaurantStatus: newStatus);

    emit(ProfileLoaded(updatedUser)); // UI updates immediately

    try {
      final freshUser = await _profileService.toggleRestaurantStatus();
      emit(ProfileLoaded(freshUser)); // Update with server data
    } catch (e) {
      // Revert upon failure
      emit(ProfileLoaded(user));
      throw e; // Re-throw so UI can catch and show SnackBar
    }
  }
}
