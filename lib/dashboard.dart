import 'package:flutter/material.dart';

import 'mybottomnav.dart';
import 'otpview.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int selectedindex = 0;
  List<Widget> pages = [Otpview(), Settings(), Cart()];
  final scaffoldkey=GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldkey,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          scaffoldkey.currentState!.openDrawer();
         // scaffoldkey.currentState!.closeDrawer();
        }, icon: Icon(Icons.menu_book)),
      ),
      body: pages[selectedindex],
      drawer: Drawer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              UserAccountsDrawerHeader(
                decoration:BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadiusGeometry.circular(10)
                   ) ,
                  accountName: const Text("Sreejith"),
                  accountEmail: const Text("Sreejith@gmail.com"),
                  currentAccountPicture: CircleAvatar(radius: 25,),
              ),
          
              // DrawerHeader(
              //   child: Container(
              //     child: Column(children: [CircleAvatar(radius: 50)]),
              //   ),
              // ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=0;
                  });
                },
                leading: Icon(Icons.phone_android),
                title: Text(
                  "Otp View",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
          
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=1;
                  });
                },
                leading: Icon(Icons.settings),
                title: Text(
                  "Settings",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=2;
                  });
                },
                leading: Icon(Icons.shopping_cart),
                title: Text(
                  "Cart",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=0;
                  });
                },
                leading: Icon(Icons.phone_android),
                title: Text(
                  "Otp View",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),

              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=1;
                  });
                },
                leading: Icon(Icons.settings),
                title: Text(
                  "Settings",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=2;
                  });
                },
                leading: Icon(Icons.shopping_cart),
                title: Text(
                  "Cart",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=0;
                  });
                },
                leading: Icon(Icons.phone_android),
                title: Text(
                  "Otp View",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),

              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=1;
                  });
                },
                leading: Icon(Icons.settings),
                title: Text(
                  "Settings",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=2;
                  });
                },
                leading: Icon(Icons.shopping_cart),
                title: Text(
                  "Cart",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ), ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=0;
                  });
                },
                leading: Icon(Icons.phone_android),
                title: Text(
                  "Otp View",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),

              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=1;
                  });
                },
                leading: Icon(Icons.settings),
                title: Text(
                  "Settings",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=2;
                  });
                },
                leading: Icon(Icons.shopping_cart),
                title: Text(
                  "Cart",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=0;
                  });
                },
                leading: Icon(Icons.phone_android),
                title: Text(
                  "Otp View",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),

              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=1;
                  });
                },
                leading: Icon(Icons.settings),
                title: Text(
                  "Settings",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedindex=2;
                  });
                },
                leading: Icon(Icons.shopping_cart),
                title: Text(
                  "Cart",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),

    );
  }
}
