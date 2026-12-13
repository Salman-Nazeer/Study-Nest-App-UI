import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'profile_screen.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int myScreenIndex = 0;

  List<Widget> myScreenList = [
    HomeScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: myScreenList[myScreenIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: myScreenIndex,

        selectedItemColor: const Color(0xFF6250C7),
        unselectedItemColor: Colors.black54,

        selectedFontSize: width * 0.03,
        unselectedFontSize: width * 0.03,
        iconSize: width * 0.06,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            myScreenIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
