class OrderModel {
  final String id;
  final String customerName;
  final double totalPrice;
  final String status;
  final DateTime orderDate;
  final bool isScheduled;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
    this.isScheduled = false,
  });

  OrderModel copyWith({
    String? id,
    String? customerName,
    double? totalPrice,
    String? status,
    DateTime? orderDate,
    bool? isScheduled,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      orderDate: orderDate ?? this.orderDate,
      isScheduled: isScheduled ?? this.isScheduled,
    );
  }
}