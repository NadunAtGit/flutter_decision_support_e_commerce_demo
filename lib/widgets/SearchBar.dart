import 'package:flutter/material.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(

                hintText: "Search",
                hintStyle:TextStyle(
                    color: Colors.grey.shade500
                ) ,
                prefixIcon: Icon(Icons.search_outlined,
                  color: Colors.grey.shade600,
                ),
                filled: true,
                fillColor: Color(0xFFF6F6F6),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14.0)
                )

            ),
          ),
        ),
        SizedBox(
          width: 10.0,
        ),
        Card(
          elevation: 3.0,
          color: const Color(0xFFF6F6F6),
          child: Padding(padding: const EdgeInsets.all(6.0),
            child: Icon(EvaIcons.options2Outline,
              color:Colors.black54,
              size: 32.0,
            ),
          ),
        ),
      ],
    );
  }
}