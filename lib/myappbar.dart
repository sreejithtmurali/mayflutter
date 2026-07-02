import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Myappbar extends StatefulWidget {
  const Myappbar({super.key});

  @override
  State<Myappbar> createState() => _MyappbarState();
}

class _MyappbarState extends State<Myappbar> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu)),
        title: Column(
          children: [
            Text("Flutter",style: TextStyle(fontWeight: FontWeight.w600),),
            Text("Flutter development",style: TextStyle(fontWeight: FontWeight.w300),),

          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart)),
          IconButton(onPressed: (){}, icon: Icon(Icons.settings)),
          IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
        ],
      ),
    );
  }
}
