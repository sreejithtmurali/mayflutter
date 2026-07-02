import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Mylistview.dart';

class Reordrablelist extends StatefulWidget {
  const Reordrablelist({super.key});

  @override
  State<Reordrablelist> createState() => _ReordrablelistState();
}

class _ReordrablelistState extends State<Reordrablelist> {
  List<Category> catlist = [
    Category(
      catanme: "Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ec69cad532b8a8b7e3e6dea7f6a0cb2a&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
    Category(
      catanme: "Mens Shose",
      catimage:
          "https://th.bing.com/th?id=ORMS.ce32b71034d55c39bd1874f7c801384c&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    ),
    Category(
      catanme: "Kids Shose",
      catimage:
          "https://img-s-msn-com.akamaized.net/tenant/amp/entityid/AA26dtZ6.img?w=768&h=512&m=6&x=389&y=69&s=104&d=104",
    ),
    Category(
      catanme: "Shose2",
      catimage:
          "https://img-s-msn-com.akamaized.net/tenant/amp/entityid/AA26cWwP.img?w=549&h=309&m=6",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reorderable list")),
      body: ReorderableListView.builder(
        itemCount: catlist.length,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,

        itemBuilder: (context, index) {
          return Padding(
            key: ValueKey(catlist[index].catanme),
            padding: const EdgeInsets.all(8.0),
            child: Image.network(
              "${catlist[index].catimage}",
              height: 100,
              width: 100,
              fit: .contain,
            ),
          );
        },

        onReorderItem: (oldindex, newindex) {
          setState(() {

            final  item = catlist.removeAt(oldindex);
            catlist.insert(newindex, item);

          });
        },
      ),
    );
  }
}
