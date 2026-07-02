import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mycustomappbar extends StatefulWidget {
   Mycustomappbar({super.key});

  @override
  State<Mycustomappbar> createState() => _MycustomappbarState();
}

class _MycustomappbarState extends State<Mycustomappbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(MediaQuery.widthOf(context), 150),
        child: Container(
            padding:  EdgeInsets.symmetric(horizontal: 10,vertical: 24),
            decoration: BoxDecoration(color: Colors.blue),
          child: Row(
            children: [
              CircleAvatar(radius: 30,),
              SizedBox(width: 8,),
              Text("Sreejith",style: TextStyle(fontSize: 20,color: Colors.white, fontWeight: FontWeight.w700),),
              Spacer(),
              IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart,color: Colors.white,)),
              IconButton(onPressed: (){}, icon: Icon(Icons.settings,color: Colors.white,)),
              IconButton(onPressed: (){}, icon: Icon(Icons.more_vert,color: Colors.white,)),
            ],
          ),
        ),
      ),
    );
  }
}
