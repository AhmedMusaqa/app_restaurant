class OfferModel {
  final String id;
  final String title;
  final String description;
  final double discountValue;
  final bool isPercentage;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  OfferModel({
    required this.id,
    required this.title,
    required this.description,
    required this.discountValue,
    required this.isPercentage,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) => OfferModel(
    id: json['id'] ?? '',
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    discountValue: (json['discount_value'] as num).toDouble(),
    isPercentage: json['is_percentage'] ?? true,
    startDate: DateTime.parse(json['start_date']),
    endDate: DateTime.parse(json['end_date']),
    isActive: json['is_active'] ?? true,
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'discount_value': discountValue,
    'is_percentage': isPercentage,
    'start_date': startDate.toIso8601String(),
    'end_date': endDate.toIso8601String(),
    'is_active': isActive,
  };
}