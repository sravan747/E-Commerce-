// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class Bottomnavbar extends StatelessWidget {
  void Function(int)? onTabChange;
  Bottomnavbar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: GNav(
        color: Colors.grey,
        activeColor: Colors.black,
        tabBackgroundColor: Colors.grey,
        tabActiveBorder: Border.all(color: Colors.grey),
        tabMargin: EdgeInsetsGeometry.all(10),
        hoverColor: Colors.white,
        tabBorderRadius: 25,

        onTabChange: (value) => onTabChange!(value),
        tabs: [
          GButton(icon: Icons.home, text: 'Home'),
          GButton(icon: Icons.shopping_cart, text: 'Cart'),
          GButton(icon: Icons.person, text: 'Profile'),
        ],
      ),
    );
  }
}

 
