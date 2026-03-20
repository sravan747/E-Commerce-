// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:sneakers/components/bottomnavbar.dart';
import 'package:sneakers/pages/cartpage.dart';
import 'package:sneakers/pages/shoppage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selctedindex = 0;

  void navigatorbottombar(int index) {
    setState(() {
      _selctedindex = index;
    });
  }

  final List<Widget> _pages = [const Shoppage(), const Cartpage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Bottomnavbar(
        onTabChange: (index) => navigatorbottombar(index),
      ),
    );
  }
}
