class CategoryModel {
  final int id;
  final String name;
  final String? imageUrl;
  final String slug;

  CategoryModel({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.slug,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
      slug: json['slug'],
    );
  }
}
