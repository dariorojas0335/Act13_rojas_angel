import 'package:flutter/material.dart';
import 'package:myapp/paginas/home_page.dart';

void main() {
  runApp(const ConstructoraApp());
}

class ConstructoraApp extends StatelessWidget {
  const ConstructoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dario\'s Buildings App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomePage(), // Establece la página principal
    );
  }
}
