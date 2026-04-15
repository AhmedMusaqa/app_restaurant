import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/support/data/models/support_ticket_model.dart';

abstract class SupportState {}
class SupportInitial extends SupportState {}
class SupportLoading extends SupportState {}
class SupportLoaded extends SupportState {
  final List<SupportTicketModel> tickets;
  SupportLoaded(this.tickets);
}
class ChatLoaded extends SupportState {
  final List<SupportMessageModel> messages;
  ChatLoaded(this.messages);
}

class SupportCubit extends Cubit<SupportState> {
  SupportCubit() : super(SupportInitial());

  void fetchTickets() async {
    emit(SupportLoading());
    // Dio Service integration point
    emit(SupportLoaded([]));
  }

  void sendReply(String ticketId, String message) {
    // Logic to post message to backend
  }
}