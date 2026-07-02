import 'package:flutter/material.dart';

import 'Mylistview.dart';

class Mygridview extends StatefulWidget {
  const Mygridview({super.key});

  @override
  State<Mygridview> createState() => _MygridviewState();
}

class _MygridviewState extends State<Mygridview> {
  List<Category> catlist = [
    Category(
      catanme: "Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ec69cad532b8a8b7e3e6dea7f6a0cb2a&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
    Category(
      catanme: "Mens Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ec69cad532b8a8b7e3e6dea7f6a0cb2a&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
    Category(
      catanme: "Kids Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ec69cad532b8a8b7e3e6dea7f6a0cb2a&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
    Category(
      catanme: "Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ec69cad532b8a8b7e3e6dea7f6a0cb2a&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: GridView(
      //   shrinkWrap: true,
      //   scrollDirection: .vertical,
      //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //     crossAxisCount: 2,
      //     crossAxisSpacing: 10,
      //     mainAxisSpacing: 20,
      //     mainAxisExtent: 150,
      //   ),
      //   children: [
      //     Center(child: Container(color: Colors.red, width: 100, height: 100)),
      //     Container(color: Colors.green),
      //     Container(color: Colors.yellow),
      //     Container(color: Colors.blue),
      //     Container(color: Colors.orange),
      //     Container(color: Colors.purple),
      //   ],
      // ),
      body: GridView.builder(
        itemCount: catlist.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 4,
          mainAxisSpacing: 8,
          mainAxisExtent: 200,
        ),
        itemBuilder: (context, index) {
          return GridTile(
            header: Container(
              padding: EdgeInsets.all(8),
              color: Colors.black54,
              child: Text("${catlist[index].catanme}"),
            ),
            footer: Container(
              padding: EdgeInsets.all(8),
              color: Colors.blue.shade100,
              child: Text("${catlist[index].catanme}"),
            ),
            child: Image.network("${catlist[index].catimage}",fit: .cover,),
          );
        },
      ),
    );
  }
}
