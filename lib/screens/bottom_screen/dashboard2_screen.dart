import 'package:flutter/material.dart';
import 'package:flutter_for_college/screens/bottom_screen/about_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/cart_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/home_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/profile_screen.dart';

class Dashbaord2Screen extends StatefulWidget {
  const Dashbaord2Screen({super.key});

  @override
  State<Dashbaord2Screen> createState() => _Dashbaord2ScreenState();
}

class _Dashbaord2ScreenState extends State<Dashbaord2Screen> {
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen = [
    const HomeScreen(),
    const CartScreen(),
    const ProfileScreen(),
    const AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard 2"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        leading: const BackButton(color: Colors.white,),
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const[
        BottomNavigationBarItem(icon: Icon(Icons.home),
        label: 'Home',),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),
        label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.person),
        label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.circle),
        label: 'About'),
      ],
      backgroundColor: Colors.lightBlue,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.black,
      currentIndex: _selectedIndex,
      onTap: (index){
        setState(() {
          _selectedIndex = index;
        });
      },
      ),
    );
  }
}