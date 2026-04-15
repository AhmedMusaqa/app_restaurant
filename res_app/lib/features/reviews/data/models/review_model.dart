class ReviewModel {
  final String id;
  final String customerName;
  final String? customerImage;
  final double rating;
  final String comment;
  final DateTime date;
  final String? ownerReply;

  ReviewModel({
    required this.id,
    required this.customerName,
    this.customerImage,
    required this.rating,
    required this.comment,
    required this.date,
    this.ownerReply,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    id: json['id'] ?? '',
    customerName: json['customer_name'] ?? 'Anonymous',
    customerImage: json['customer_image'],
    rating: (json['rating'] as num).toDouble(),
    comment: json['comment'] ?? '',
    date: DateTime.parse(json['created_at']),
    ownerReply: json['owner_reply'],
  );
}