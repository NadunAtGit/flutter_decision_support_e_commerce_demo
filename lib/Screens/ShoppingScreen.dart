import 'package:e_commerce/widgets/SBetweenRow.dart';
import 'package:flutter/material.dart' hide SearchBar;
import 'package:e_commerce/widgets/SearchBar.dart';
import 'package:e_commerce/widgets/CatRibbon.dart';
import 'package:e_commerce/Data/categories.dart';
import 'package:e_commerce/widgets/GridCard.dart';
import 'package:e_commerce/Data/product_data.dart';
import '../Data/product.dart';

class Shoppingscreen extends StatefulWidget {
  const Shoppingscreen({super.key});

  @override
  State<Shoppingscreen> createState() => _ShoppingscreenState();
}

class _ShoppingscreenState extends State<Shoppingscreen> {

  int selectedIndex = 0;
  String selectedCategory = categories[0];

  List<Product> get filteredProducts {
    return products
        .where((product) => product.category == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0,left: 12.0,right: 12.0),
          child: Column(

            children: [
              SizedBox(height: 15.0,),
              SearchBar(),
              SizedBox(height: 12.0,),
              SBetweenRow(leftText: 'Categories', rightText: 'See All'),
              SizedBox(height: 12.0,),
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
              SizedBox(height: 12.0,),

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
                          product: filteredProducts[index],
                      );
                    },
                  )
              )
            ],
          ),
        ),
    );
  }
}
