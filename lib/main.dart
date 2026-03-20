import 'package:flutter/material.dart';
import 'package:sneakers/pages/intropage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Intropage(),
      debugShowCheckedModeBanner: false,
    );
  }
}