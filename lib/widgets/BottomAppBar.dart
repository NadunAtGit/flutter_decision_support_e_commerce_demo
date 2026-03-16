import 'package:flutter/material.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';

class CustomBottomAppBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected; // This "notifies" the parent

  const CustomBottomAppBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65.0,
      decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black26,
                blurRadius: 14.0,
                offset: Offset(0, 5)
            )
          ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildIcon(EvaIcons.homeOutline, 0),
          _buildIcon(EvaIcons.shoppingBagOutline, 1),
          _buildIcon(EvaIcons.heartOutline, 2),
          _buildIcon(EvaIcons.personOutline, 3),
        ],
      ),
    );
  }

  // Helper to keep the code clean
  Widget _buildIcon(IconData icon, int index) {
    return GestureDetector(
      onTap: () => onTabSelected(index),
      child: Icon(
        icon,
        color: selectedIndex == index ? Colors.orange : Colors.black54,
        size: 28.0,
      ),
    );
  }
}