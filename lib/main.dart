import 'package:flutter/material.dart';
import 'package:nokia/dashboard.dart';
import 'package:nokia/my_url_launcher.dart';
import 'package:nokia/mygridview.dart';
import 'package:nokia/otpview.dart';
import 'package:nokia/reordrablelist.dart';
import 'package:nokia/searchview.dart';
import 'package:nokia/seperatedlist.dart';

import 'Mylistview.dart';
import 'customtabbar.dart';
import 'grid_productview.dart';
import 'mybottomnav.dart';
import 'mycarousal.dart';
import 'mycontacts.dart';
import 'mydataTable.dart';
import 'myimage_picker.dart';
import 'mypageview.dart';
import 'mypermissionhanler.dart';
import 'mystaggerdgrid.dart';
import 'mytable.dart';
import 'mytabview.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyUrlLauncher());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment:
            .start, //in column cross-axis is vertical    default:center
        mainAxisAlignment:
            .spaceEvenly, // in column main-axis is vertical      default:start
        children: [
          Text("data"),
          Text("data"),
          Text("data"),
          Center(
            child: Text(
              "Sreejith Murali",
              maxLines: 2,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                // color: Color(0xff000000)//   0xff  Color(0xffffffff)   Color(0xff000000)
                color: Colors.indigoAccent,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
                wordSpacing: 5,
                fontStyle: FontStyle.italic,
                decoration: TextDecoration.none,
                //backgroundColor: Colors.yellow,
                shadows: [
                  Shadow(blurRadius: 10, color: Colors.grey),
                  Shadow(
                    blurRadius: 20,
                    color: Colors.yellow,
                    offset: Offset(-5, 4),
                  ),
                ],
              ),
            ),
          ),
          RichText(
            text: TextSpan(
              text: "Hello",
              style: TextStyle(color: Colors.red, fontStyle: FontStyle.italic),
              children: [
                TextSpan(
                  text: " Welcome to",
                  style: TextStyle(color: Colors.blue),
                ),
                TextSpan(
                  text: "Flutter",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.face,
            size: 50,
            color: Color(0xff000000),
            shadows: [
              // Shadow(
              //   color: Colors.black.withValues(alpha: .5),
              //   offset: Offset(24, 24),
              //   blurRadius: 5,
              // )
              BoxShadow(
                color: Colors.black.withValues(alpha: .3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(2, 4),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
