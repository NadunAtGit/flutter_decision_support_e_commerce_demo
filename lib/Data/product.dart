class Product {
  final String image;
  final String name;
  final String category;
  final String ? description;
  final double price;
  final double oldPrice;
  final bool isFavorite;

  Product({
    required this.image,
    required this.name,
    required this.price,
    this.description,
    required this.category,
    required this.oldPrice,
    this.isFavorite = false,
  });
}
