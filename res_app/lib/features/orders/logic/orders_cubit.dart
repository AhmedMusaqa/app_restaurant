import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/order_model.dart';

// --- States ---
abstract class OrdersState {}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersLoaded extends OrdersState {
  final List<OrderModel> activeOrders;
  final List<OrderModel> scheduledOrders;
  OrdersLoaded({required this.activeOrders, required this.scheduledOrders});
}

class OrdersError extends OrdersState {
  final String message;
  OrdersError(this.message);
}

// --- Cubit ---
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  List<OrderModel> _allOrders = [];

  /// Fetches all orders (Active and Scheduled)
  void fetchOrders() async {
    emit(OrdersLoading());
    try {
      // Simulate API Delay
      await Future.delayed(const Duration(seconds: 1));

      // Dummy Data - Replace with your API call later
      _allOrders = [
        OrderModel(
          id: "101",
          customerName: "Alice Johnson",
          totalPrice: 25.50,
          status: "Pending",
          orderDate: DateTime.now(),
          isScheduled: false,
        ),
        OrderModel(
          id: "102",
          customerName: "Bob Smith",
          totalPrice: 42.00,
          status: "Preparing",
          orderDate: DateTime.now(),
          isScheduled: false,
        ),
        OrderModel(
          id: "SCH-501",
          customerName: "Charlie Brown",
          totalPrice: 15.00,
          status: "Scheduled",
          orderDate: DateTime.now().add(const Duration(days: 1)),
          isScheduled: true,
        ),
      ];

      _emitLoadedState();
    } catch (e) {
      emit(OrdersError("Failed to load orders."));
    }
  }

  /// Updates the status of an order (e.g., Pending -> Preparing -> Delivered)
  void updateOrderStatus(String orderId, String newStatus) async {
    try {
      final index = _allOrders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _allOrders[index] = _allOrders[index].copyWith(status: newStatus);
        _emitLoadedState();
      }

      // Call API here: await _repository.updateStatus(orderId, newStatus);
    } catch (e) {
      emit(OrdersError("Failed to update order status."));
    }
  }

  /// Helper to filter and emit state
  void _emitLoadedState() {
    final active = _allOrders.where((o) => !o.isScheduled).toList();
    final scheduled = _allOrders.where((o) => o.isScheduled).toList();
    emit(OrdersLoaded(activeOrders: active, scheduledOrders: scheduled));
  }
}