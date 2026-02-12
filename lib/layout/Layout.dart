import 'package:flutter/material.dart';

import '../screens/categoryscreen.dart';
import '../screens/homescreen.dart';
import '../screens/randomscreen.dart';
class mainlayout extends StatefulWidget {
  const mainlayout({super.key});

  @override
  State<mainlayout> createState() => _mainlayoutState();
}

class _mainlayoutState extends State<mainlayout> {
  int index=0;
List<Widget>screen=[
  homescreen(),
  categoryscreen(),
  randomscreen(),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xFF352724),
        bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
      setState(() {
        index=value;
      });
    },
    unselectedItemColor: Colors.orange.shade700,
    selectedItemColor: Colors.orangeAccent,
            backgroundColor:Color(0xFF352724),
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_filled),
      label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.category_outlined),
          label:'Category'),
      BottomNavigationBarItem(icon: Icon(Icons.mode),
          label: 'AI'),

      ]
        ),
      body: screen[index],

      // body:PageView.builder(
      //   itemCount: 3,
      //   itemBuilder: (BuildContext context, int index) {
      //     return screen[index];
      //   },
      //) ,
    );
  }
}

