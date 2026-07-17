class Book {
  final int id;
  final String title;
  final String author;
  final double price;
  final String category;
  final String description;
  final String image; // yerel asset yolu, ör: assets/images/c1.png
  final bool featured;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.category,
    required this.description,
    required this.image,
    required this.featured,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as int,
      title: json['title'] as String,
      author: json['author'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      featured: json['featured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'price': price,
        'category': category,
        'description': description,
        'image': image,
        'featured': featured,
      };
}
