import 'product.dart';

final List<String> categories = [
  "Men", "Women", "Kids", "Girls", "Homewares", "SportItems"
];

final List<String> imageAssets = [
  "assets/p1.png",
  "assets/p2.png",
  "assets/p3.png",
  "assets/p4.png",
  "assets/p5.png",
];

final List<Product> products = List.generate(35, (index) {
  String image = imageAssets[index % imageAssets.length];
  String category = categories[index % categories.length];

  return Product(
    image: image,
    name: "$category Item ${index + 1}",
    description:
    "This is a high-quality $category product designed for comfort and durability. Perfect for daily use and stylish occasions.",
    price: 50 + (index * 2),
    oldPrice: 100 + (index * 2),
    category: category,
  );
});