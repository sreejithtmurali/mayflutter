import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mycontainer extends StatelessWidget {
  const Mycontainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 100,
            width: 200,
            color: Colors.red,
            // padding: EdgeInsets.all(10),
            // padding: EdgeInsets.only(top: 20,left: 20),
            // padding: EdgeInsets.fromLTRB(30, 20, 20, 20),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: Text("data"),
          ),

          Container(
            height: 100,
            width: 200,
            color: Colors.yellow,
            padding: EdgeInsets.all(10),
            child: Text("data"),
            margin: EdgeInsets.all(2),
          ),
          Container(
            height: 100,
            width: 200,
            // color: Colors.yellow,
            padding: EdgeInsets.all(10),
            child: Text("data", style: TextStyle(color: Colors.white)),
            decoration: BoxDecoration(
              color: Colors.greenAccent,
              image: DecorationImage(
                image: AssetImage("assets/images/mio.jpg"),
                fit: .cover,
              ),
              border: Border.all(width: .5, color: Colors.blue),
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          Container(
            height: 100,
            width: 100,
            padding: EdgeInsets.all(10),
            child: Text("data", style: TextStyle(color: Colors.white)),
            decoration: BoxDecoration(
              color: Colors.greenAccent,
              image: DecorationImage(
                image: NetworkImage("https://th.bing.com/th?id=ORMS.4882be630767995a61cac2728907f066&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0"),
                fit: .cover,
              ),
              border: Border.all(width: 2, color: Colors.blue),
              shape: BoxShape.circle,
            ),
          ),

          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 10,
                  offset: Offset(4, 4),
                ),
              ],
            ),
            child: Text("data"),
            alignment: Alignment.center,
            transform: Matrix4.rotationZ(.5),
            transformAlignment: Alignment.topLeft,
          ),

          Transform.rotate(
            angle: 20,
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.purple,
                  Colors.purpleAccent,
                  Colors.deepPurpleAccent,
                  Colors.black
                ],
                  begin: AlignmentGeometry.topCenter,
                  end: AlignmentGeometry.bottomLeft
                )
              ),
            ),
          )


        ],
      ),
    );
  }
}
/*
Container
Sizing(height,width)
Styling(color,decoration,gradient,image,shape,border,border radius)
spacing(padding,margin)
Alignment(alignment)

 */