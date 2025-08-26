class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    String imageUrl = "";

    // Agar images list available hai aur empty nahi hai
    if (json['images'] != null && json['images'].isNotEmpty) {
      imageUrl = json['images'][0];
    }

    // Agar imageUrl invalid hai ya empty hai to ek default image use karo
    if (imageUrl.isEmpty || imageUrl.startsWith("[")) {
      imageUrl =
      "https://via.placeholder.com/150"; // ✅ Placeholder Image (fallback)
    }

    return Product(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      price: (json['price'] as num).toDouble(),
      description: json['description'] ?? 'No Description',
      image: imageUrl,
      category: json['category'] != null ? json['category']['name'] : 'Unknown',
    );
  }
}








