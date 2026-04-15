import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/offers/data/models/offer_model.dart';

abstract class OffersState {}
class OffersInitial extends OffersState {}
class OffersLoading extends OffersState {}
class OffersLoaded extends OffersState {
  final List<OfferModel> offers;
  OffersLoaded(this.offers);
}
class OffersError extends OffersState {
  final String message;
  OffersError(this.message);
}

class OffersCubit extends Cubit<OffersState> {
  OffersCubit() : super(OffersInitial());

  void fetchOffers() async {
    emit(OffersLoading());
    try {
      // Prepared for Dio service integration
      emit(OffersLoaded([]));
    } catch (e) {
      emit(OffersError("Could not refresh offers"));
    }
  }

  void updateOfferStatus(String id, bool isActive) {
    // API Call placeholder
  }
}