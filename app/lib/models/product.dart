class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> categories;
  final List<String> sizes;
  final List<ColorVariant> colors;
  final double rating;
  final int reviewCount;
  final bool isNew;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categories,
    required this.sizes,
    required this.colors,
    this.rating = 4.0,
    this.reviewCount = 0,
    this.isNew = false,
  });
}

class ColorVariant {
  final String name;
  final String hexCode;
  final String imageUrl;

  ColorVariant({
    required this.name,
    required this.hexCode,
    required this.imageUrl,
  });
}