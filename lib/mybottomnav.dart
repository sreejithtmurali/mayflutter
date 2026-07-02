import 'package:convex_bottom_bar_renew/convex_bottom_bar_renew.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nokia/otpview.dart';

class Mybottomnav extends StatefulWidget {
  const Mybottomnav({super.key});

  @override
  State<Mybottomnav> createState() => _MybottomnavState();
}

class _MybottomnavState extends State<Mybottomnav> {
  int selectedindex = 0;
  List<Widget> pages = [Otpview(), Settings(), Cart()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[selectedindex],
      // bottomNavigationBar: BottomNavigationBar(
      //   type: BottomNavigationBarType.fixed,
      //   backgroundColor: Colors.green,
      //   selectedFontSize: 16,
      //   unselectedFontSize: 12,
      //   selectedIconTheme: IconThemeData(size: 30),
      //   unselectedIconTheme: IconThemeData(size: 20),
      //   selectedItemColor: Colors.black,
      //   unselectedItemColor: Colors.grey,
      //   onTap: (int index) {
      //     setState(() {
      //       selectedindex = index;
      //     });
      //   },
      //   currentIndex: selectedindex,
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home_outlined),
      //       activeIcon: Icon(Icons.home),
      //       label: "Home",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.settings),
      //       label: "Settings",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.shopping_cart_rounded),
      //       label: "cart",
      //     ),
      //   ],
      // ),
      // bottomNavigationBar: CurvedNavigationBar(
      //   index: selectedindex,
      //   onTap: (int index){
      //     setState(() {
      //       selectedindex=index;
      //     });
      //   },
      //   backgroundColor: Colors.transparent,
      //   color: Colors.green,
      //   items: [
      //     CurvedNavigationBarItem(child: Icon(Icons.home),label: "Home"),
      //     CurvedNavigationBarItem(child: Icon(Icons.settings),label: "Settings"),
      //     CurvedNavigationBarItem(child: Icon(Icons.shopping_cart),label: "Cart")
      //   ],
      // ),
        bottomNavigationBar: ConvexAppBar(

          style: TabStyle.flip,
            initialActiveIndex:selectedindex,
          items: [
            TabItem(icon: Icons.home, title: 'Home'),
            TabItem(icon: Icons.settings, title: 'Settings'),
            TabItem(icon: Icons.shopping_cart, title: 'Cart'),
          ],
          onTap: (int i) {
            setState(() {
              selectedindex=i;
            });
          },
        )
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      backgroundColor: Colors.purple,
    );
  }
}

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      backgroundColor: Colors.yellow,
    );
  }
}

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      backgroundColor: Colors.blue,
    );
  }
}
