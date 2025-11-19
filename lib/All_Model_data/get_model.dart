class ProductModel {
  final int id;
  final String title;
  final String excerpt;
  final String content;
  final String featuredImage;
  final Author author;
  final List<String> categories;

  ProductModel({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.featuredImage,
    required this.author,
    required this.categories,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      excerpt: json['excerpt'] ?? '',
      content: json['content'] ?? '',
      featuredImage: json['featured_image'] ?? '',
      author: Author.fromJson(json['author'] ?? {}),
      categories: List<String>.from(json['categories'] ?? []),
    );
  }
}

class Author {
  final int id;
  final String name;
  final String avatar;

  Author({
    required this.id,
    required this.name,
    required this.avatar,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }
}
