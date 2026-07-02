import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Clipwidgets extends StatefulWidget {
  const Clipwidgets({super.key});

  @override
  State<Clipwidgets> createState() => _ClipwidgetsState();
}

class _ClipwidgetsState extends State<Clipwidgets> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(30),
              child: Image.network(
                "https://th.bing.com/th?id=ORMS.314d7fa60898cd70339b88c39f0ee270&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
                height: 200,
                width: 200,
                fit: .cover,
              ),
            ),
          ),
          Center(
            child: ClipOval(
              // borderRadius: BorderRadiusGeometry.circular(30),
              child: Image.network(
                "https://th.bing.com/th?id=ORMS.314d7fa60898cd70339b88c39f0ee270&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
                height: 200,
                width: 200,
                fit: .cover,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4,vertical: 4),
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadiusGeometry.circular(10),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.network(
                    "https://th.bing.com/th?id=ORMS.314d7fa60898cd70339b88c39f0ee270&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
                    height: 170,
                    width: 250,
                    fit: .cover,
                  ),
                ),
                Positioned(
                    left: 4,
                    top: 175,
                    child: Text("FIFA 2026",style: TextStyle(fontWeight: FontWeight.w600),)),
                Positioned(
                    left: 4,
                    top: 194,
                    child: Text("America",style: TextStyle(fontSize: 12),)),
                Positioned(
                    left: 4,
                    top: 210,
                    child: Text("America nvbaskhdvaudsxnzVXua",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300),)),
                Positioned(
                  right: 14,
                  top: 16,
                  child: Icon(Icons.favorite,color: Colors.red,size: 30,),
                ),
                Positioned(
                  left: 0,
                  top: 40,
                  child: Container(color: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
                    child: Text("30% OFF"),
                  ),
                )
              ],),
          )
        ],
      ),
    );
  }
}
