import 'package:flutter/material.dart';


class SBetweenRow extends StatelessWidget {
  final String leftText;
  final String rightText;

  const SBetweenRow({
    super.key,
    required this.leftText,
    required this.rightText,
  });


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(leftText,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20.0
          ),

        ),
        Text(rightText,
          style: TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 15.0,
              color: Colors.grey.shade600
          ),

        )
      ],
    );
  }
}