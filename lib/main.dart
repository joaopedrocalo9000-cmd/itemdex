import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ItemDexApp());
}

class ItemDexApp extends StatelessWidget {
  const ItemDexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ItemDex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}