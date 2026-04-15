class OrderItemModel {
  final String mealName;
  final int quantity;
  final double pricePerUnit;
  final List<ItemCustomization> customizations;
  final String? note;

  OrderItemModel({
    required this.mealName,
    required this.quantity,
    required this.pricePerUnit,
    required this.customizations,
    this.note,
  });

  double get totalItemPrice => (pricePerUnit * quantity) +
      customizations.fold(0, (sum, item) => sum + item.extraPrice);
}

class ItemCustomization {
  final String name; // e.g., "Extra Cheese"
  final double extraPrice;

  ItemCustomization({required this.name, required this.extraPrice});
}