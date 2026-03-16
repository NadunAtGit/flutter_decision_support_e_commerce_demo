import 'package:flutter/material.dart';
import '../Data/product.dart';
import '../screens/Productscreen.dart';
import '../Data/interaction_tracker.dart';

class GridCard extends StatelessWidget {
  final Product product;

  const GridCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        InteractionTracker.logEvent("product_click", {
          "product_name": product.name,
          "category": product.category,
        });
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Productscreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF6F6F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    // Favorite icon at top-right
                    const Positioned(
                      top: 10,
                      right: 10,
                      child: Icon(Icons.favorite_border),
                    ),

                    // Image aligned at bottom
                    Positioned(
                      bottom: 0, // align image to bottom
                      left: 0,
                      right: 0,
                      child: SizedBox(
                        height: 140, // fixed height for consistency
                        child: Image.asset(
                          product.image,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
              )

            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "\$${product.price.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 23,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "\$${product.oldPrice.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
