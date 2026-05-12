class CategoryModel {
  final int id;
  final String name;
  final String imageUrl;

  CategoryModel({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    String rawUrl = json['image_url'] ?? json['imageUrl'] ?? json['image'] ?? '';
    if (rawUrl.startsWith('http://') && rawUrl.contains('trycloudflare.com')) {
      rawUrl = rawUrl.replaceFirst('http://', 'https://');
    }

    return CategoryModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? 'Unknown',
      imageUrl: rawUrl,
    );
  }
}
