import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Initialize Hive
  // TODO: Initialize Dependency Injection

  runApp(const CocktailViewerApp());
}

/// Main application widget
class CocktailViewerApp extends StatelessWidget {
  const CocktailViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cocktail Viewer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Cocktail Viewer App'),
        ),
      ),
    );
  }
}
