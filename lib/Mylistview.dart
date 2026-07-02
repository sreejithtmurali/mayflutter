import 'package:flutter/material.dart';

class Mylistview extends StatefulWidget {
  const Mylistview({super.key});

  @override
  State<Mylistview> createState() => _MylistviewState();
}

class _MylistviewState extends State<Mylistview> {
  List<String> categories = [
    "Grosory",
    "Books",
    "Beverages",
    "Icecream",
    "Grosory",
    "Books",
    "Beverages",
    "Icecream",
    "Grosory",
    "Books",
    "Beverages",
    "Icecream",
  ];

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
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Container(
                height: 140,
                child: ListView.builder(
                  itemCount: catlist.length,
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
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                "${catlist[index].catimage}",
                              ),
                              radius: 45,
                            ),
                            SizedBox(height: 8),
                            Text("${catlist[index].catanme}"),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  "Hot Selling",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      elevation: 4,
                      child: ListTile(
                        leading: CircleAvatar(radius: 30),
                        title: Text(
                          "Sreejith",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          "Hai da....",
                          style: TextStyle(fontWeight: FontWeight.w400),
                        ),
                        trailing: Column(
                          mainAxisAlignment: .spaceAround,
                          children: [
                            Text(
                              "12:10 PM",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.green,
                              child: Text("1", style: TextStyle(fontSize: 10)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Category {
  String catanme;
  String catimage;

  Category({required this.catanme, required this.catimage});
}
