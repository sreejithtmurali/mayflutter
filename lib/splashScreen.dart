import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nokia/loginpage.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //   Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) =>  Loginpage()));
    // Navigator.pop(context);
    //  Timer(Duration(seconds: 5),(){});
    // Timer(Duration(seconds: 5), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (BuildContext context) => Loginpage()),
    //   );
    // });
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (BuildContext context) => Loginpage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Icon(Icons.face, color: Colors.blue, size: 100)),
    );
  }

}
