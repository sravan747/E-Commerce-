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
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blueGrey,
        leading: Builder(builder: (context)=>IconButton(
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          icon: Icon(Icons.menu, color: Colors.white),
          color: Colors.white,
        ),
      ),),
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: Center(
          child: Column(
            children: [
              DrawerHeader(
                child: Image.asset('assets/images/logo.png',color: Colors.white,)
                ),
          
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: Divider(
                //     color: Colors.grey,
                //   ),
                // ),

                SizedBox(height: 15,),
          
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.home,
                      color: Colors.white,
                    ),
                    title: Text(
                      'Home',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                SizedBox(height: 10,),
          
                Padding(
            
                  padding: const EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.shopping_bag,
                      color: Colors.white,
                    ),
                    title: Text(
                      'Cart',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )
            ],
          ),
        ),
      ),
      body: _pages[_selctedindex],
    );
  }
}
