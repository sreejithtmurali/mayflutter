import 'package:flutter/material.dart';
import 'package:nokia/category_detailsPage.dart';

import 'Mylistview.dart';

class Seperatedlist extends StatefulWidget {
  const Seperatedlist({super.key});

  @override
  State<Seperatedlist> createState() => _SeperatedlistState();
}

class _SeperatedlistState extends State<Seperatedlist> {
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
      appBar: AppBar(title: Text("Listview,seperated()")),
      body: ListView.separated(
        itemCount: catlist.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CategoryDetailspage(category: catlist[index]),
                ),
              );
            },
            leading: CircleAvatar(
              backgroundImage: NetworkImage("${catlist[index].catimage}"),
            ),
            title: Text("${catlist[index].catanme}"),
          );
        },
        separatorBuilder: (context, index) {
          return Divider();
        },
      ),
    );
  }
}
