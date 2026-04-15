import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/reviews/data/models/review_model.dart';

abstract class ReviewsState {}
class ReviewsInitial extends ReviewsState {}
class ReviewsLoading extends ReviewsState {}
class ReviewsLoaded extends ReviewsState {
  final List<ReviewModel> reviews;
  ReviewsLoaded(this.reviews);
}
class ReviewsError extends ReviewsState {
  final String message;
  ReviewsError(this.message);
}

class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsCubit() : super(ReviewsInitial());

  void fetchReviews() async {
    emit(ReviewsLoading());
    try {
      // Dio service call will go here
      emit(ReviewsLoaded([]));
    } catch (e) {
      emit(ReviewsError("Failed to fetch reviews"));
    }
  }

  void submitReply(String reviewId, String reply) async {
    // Logic to send reply to backend using Dio
  }
}