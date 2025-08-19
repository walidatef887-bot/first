
import 'package:flutter/material.dart';
import 'package:task_10_two/cart_screen.dart';
import 'package:task_10_two/category_screen.dart';
import 'package:task_10_two/home_screen.dart';
import 'package:task_10_two/profile_screen.dart';

class Navigation extends StatefulWidget {
  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {

  List<Widget> pages = [HomeScreen(),Category(),Cart(),Profile()];
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // For more than 3 items
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: pageIndex, // Default selected index
        onTap: (index) {
          //pageIndex = index;
          print("Tapped index: $index");
          print("pageIndex: $pageIndex");
          setState(() {
            pageIndex  = index;
          });

        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
      body: IndexedStack(
        index: pageIndex,
        children: pages,
      ),
    );
  }
}