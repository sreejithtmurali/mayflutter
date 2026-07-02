import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Mylistview.dart';

class Searchview extends StatefulWidget {
  const Searchview({super.key});

  @override
  State<Searchview> createState() => _SearchviewState();
}

class _SearchviewState extends State<Searchview> {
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
  List<Category> filterdcatlist = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    filterdcatlist.addAll(catlist);
  }

  void search(String query) {
    filterdcatlist = catlist.where((item) {
      return item.catanme.toLowerCase().contains(query.toLowerCase());
    }).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                search(value);
              },
              onSubmitted: (value) {
                search(value);
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                hintText: "Search",
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Container(
            height: 198,
            child: ListView.builder(
              itemCount: filterdcatlist.length,
              shrinkWrap: true,
              scrollDirection: .horizontal,
              physics: BouncingScrollPhysics(),

              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 100,
                    height: 130,
                    child: Column(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .center,
                      children: [
                        Opacity(
                          opacity: .3,
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(
                              "${filterdcatlist[index].catimage}",
                            ),
                            radius: 45,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text("${filterdcatlist[index].catanme}"),
                        Tooltip(
                          message: "Edit category",
                          child: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.menu),
                          tooltip: "menu",
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
