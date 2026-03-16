import 'package:flutter/material.dart';
import 'package:e_commerce/widgets/SBetweenRow.dart';
import 'package:e_commerce/widgets/GridCard.dart';
import 'package:e_commerce/Data/product_data.dart';
import 'package:e_commerce/Data/product.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:e_commerce/widgets/SearchBar.dart' as custom;
import 'package:e_commerce/widgets/BottomAppBar.dart' as bab;
import 'package:e_commerce/widgets/CatRibbon.dart';
import 'package:e_commerce/Data/categories.dart';
import 'package:e_commerce/Data/product_data.dart';
import '../Data/product.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  int selectedIndex = 0;
  String selectedCategory = categories[0];

  List<Product> get filteredProducts {
    return products
        .where((product) => product.category == selectedCategory)
        .toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),

        child: Column(
          children: [
            SizedBox(height: 30.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    children: [
                      Card(
                        color: Colors.orange,
                        elevation: 4.0, // Adds a subtle shadow for depth
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13.0), // Rounded modern corners
                        ),
                        clipBehavior: Clip.antiAlias, // Ensures the image is clipped to the card's shape
                        margin: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0, bottom: 0.0),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0), // Creates a small "border" effect around the image
                          child: Image.asset(
                            'assets/60122.webp',
                            width: 40.0, // Slightly larger for better visibility
                            height: 40.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Hello Rahul",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.grey
                            ),
                          ),
                          Text("Good Morning!",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15.0
                            ),
                          ),
                        ],
                      )
                    ],
                ),
                Row(
                  children: [
                    Card(

                      elevation: 3.0,
                      color: const Color(0xFFF5F5F5),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Icon(Icons.notifications_active_outlined,
                          color:Colors.black,
                          size: 28.0,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15.0,
                    ),
                    Card(
                      elevation: 3.0,
                      color: const Color(0xFFF5F5F5),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Icon(Icons.shopping_bag_outlined,
                          color:Colors.black,
                          size: 28.0,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),

            SizedBox(height: 30.0,),
            custom.SearchBar(),

            SizedBox(height: 30.0,),

            SBetweenRow(
              leftText: "Categories",
              rightText: "See All",
            ),
            SizedBox(
              height: 20,
            ),
            CatRibbon(
              categories: categories,
              selectedIndex: selectedIndex,
              onCategorySelected: (index) {
                setState(() {
                  selectedIndex = index;
                  selectedCategory = categories[index];
                });
              },
            ),



            Stack(
              // This allows the image to be visible when it moves outside the stack boundaries
              clipBehavior: Clip.none,
              children: [
                // 1. The Background Card
                Container(
                  margin: const EdgeInsets.only(top: 20.0),
                  height: 220.0,
                  width: double.infinity, // Ensure container takes full width
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(20.0),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.orange,
                        Colors.orange.shade300,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Get Your\nSpecial Sale\nUp to 40%",
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFF6F6F6)
                          ),
                          child: const Text("Shop Now",
                            style: TextStyle(
                              fontWeight: FontWeight.w900
                            ),
                            
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                // 2. The Overflowing Image (Direct child of Stack)
                Positioned(
                  right: -50, // Move it 112px outside to the right
                  bottom: 0,
                  child: Image.asset(
                    "assets/card.png",
                    fit: BoxFit.contain,
                    height: 250, // Made slightly taller than the container for effect
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.0,),

            SBetweenRow(
              leftText: "Popular Products",
              rightText: "See All",
            ),
            SizedBox(
              height: 10,
            ),

            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  return GridCard(
                    product:filteredProducts[index],
                  );
                },
              )
            )


          ],
        ),
      ),
      // bottomNavigationBar: bab.BottomAppBar()
    );
  }
}










