import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Myflexible extends StatefulWidget {
  const Myflexible({super.key});

  @override
  State<Myflexible> createState() => _MyflexibleState();
}

class _MyflexibleState extends State<Myflexible> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(width: 100, height: 100, color: Colors.red),
              ),
              Expanded(
                child: Container(width: 100, height: 100, color: Colors.green),
              ),
              Expanded(
                child: Container(width: 100, height: 100, color: Colors.blue),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(width: 100, height: 100, color: Colors.red),
              ),
              Expanded(
                flex: 2,
                child: Container(width: 100, height: 100, color: Colors.green),
              ),
              Expanded(
                flex: 3,
                child: Container(width: 100, height: 100, color: Colors.blue),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Container(height: 100, width: 100, color: Colors.red),
              //flexible allows child to take available space but doesnt force to fill everything
              Flexible(child: Container(height: 100, color: Colors.green)),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Flexible(
                flex: 1,
                fit: FlexFit.tight,
                child: Container(height: 100, width: 100, color: Colors.red),
              ),
              //flexible allows child to take available space but doesnt force to fill everything
              Flexible(
                flex: 3,
                fit: FlexFit.tight,
                child: Container(height: 100, width: 100, color: Colors.green),
              ),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
             Icon(Icons.person),
              Flexible(
                child: Container(
                  color: Colors.red,
                  child: Text("flexible flexible allows child to take available space but doesnt force to fill everything",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
