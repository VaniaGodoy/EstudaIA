import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const EstudaIA());
}

class EstudaIA extends StatelessWidget {
  const EstudaIA({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EstudaIA',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: HomeScreen(),
    );
  }
}