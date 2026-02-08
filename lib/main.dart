import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const InvernaderoApp());
}

class InvernaderoApp extends StatelessWidget {
  const InvernaderoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Invernadero',
      home: const HomeScreen(),
    );
  }
}
