import 'package:flutter/material.dart';
import 'package:e_commerce/Screens/HomeScreen.dart';
import 'package:e_commerce/Screens/ShoppingScreen.dart';
import 'package:e_commerce/MainWrapper.dart';
import 'package:e_commerce/Screens/ProductScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Urbanist', // This applies Urbanist to all Text widgets
        ),
      debugShowCheckedModeBanner: false,
      home: const MainWrapper()
    );
  }
}


