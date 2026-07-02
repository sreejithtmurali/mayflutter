import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mytabview extends StatefulWidget {
  const Mytabview({super.key});

  @override
  State<Mytabview> createState() => _MytabviewState();
}

class _MytabviewState extends State<Mytabview> {
  List<Widget> pages = [];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text("TabViewExample"),
          bottom: TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorWeight: 4,
            labelStyle: TextStyle(
              fontSize: 18
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: EdgeInsetsGeometry.symmetric(vertical: 10,horizontal: 4),
            indicator: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadiusGeometry.circular(10)
            ),
            isScrollable: true,
            tabAlignment: TabAlignment.start,

            tabs: [
              Tab(icon: Icon(Icons.chat), text: "Chat"),
              Tab(icon: Icon(Icons.access_time_rounded), text: "status"),
              Tab(icon: Icon(Icons.people), text: "Cammunity"),
              Tab(icon: Icon(Icons.call), text: "Call"),
            ],
          ),
        ),
        body: TabBarView(
          // children: pages
          children: [
            Container(
              color: Colors.blue.shade100,
              child: Center(child: Text("Chat")),
            ),
            Container(
              color: Colors.red.shade100,
              child: Center(child: Text("status")),
            ),
            Container(
              color: Colors.green.shade100,
              child: Center(child: Text("Cammunity")),
            ),
            Container(
              color: Colors.blue.shade100,
              child: Center(child: Text("Call")),
            ),
          ],
        ),
      ),
    );
  }
}
