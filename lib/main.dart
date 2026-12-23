import 'package:flutter/material.dart';
import 'package:api/attractions_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF9CCC65),
          foregroundColor: Colors.white,
        ),
      ),
      home: const AttractionsScreen(),
    );
  }
}
