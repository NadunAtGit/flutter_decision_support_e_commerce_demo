import 'package:flutter/material.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
// Import your screens here
import 'package:e_commerce/Screens/HomeScreen.dart';
import 'package:e_commerce/Screens/ShoppingScreen.dart';
import 'package:e_commerce/Screens/FavouritesScreen.dart';
import 'package:e_commerce/Screens/AccountScreen.dart';
import 'package:e_commerce/widgets/BottomAppBar.dart' as bab;

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const Homescreen(),
    const Shoppingscreen(),
    const Favouritesscreen(),
    const Accountscreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      // Use your custom widget here
      bottomNavigationBar: bab.CustomBottomAppBar(
        selectedIndex: _selectedIndex,
        onTabSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}