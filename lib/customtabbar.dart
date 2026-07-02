import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtabbar extends StatefulWidget {
  const Customtabbar({super.key});

  @override
  State<Customtabbar> createState() => _CustomtabbarState();
}

class _CustomtabbarState extends State<Customtabbar>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = TabController(length: 4, vsync: this);
    _controller.addListener(() {
      print("current index:${_controller.index}");
    });
  }


  @override
  void dispose() {
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          Container(
            color: Colors.blue.shade100,
            width: double.maxFinite,
            height: 200,
          ),
          TabBar(
            controller: _controller,
            labelColor: Colors.white,
            indicatorAnimation: TabIndicatorAnimation.linear,
            unselectedLabelColor: Colors.grey,
            indicatorWeight: 4,
            labelStyle: TextStyle(fontSize: 18),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: EdgeInsetsGeometry.symmetric(
              vertical: 10,
              horizontal: 4,
            ),
            indicator: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadiusGeometry.circular(5),
            ),
            //isScrollable: true,
            // tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: "Home"),
              Tab(text: "Settings"),
              Tab(text: "About"),
              Tab(text: "Contact"),
            ],
          ),
          Container(
            height: 200,
            width: double.maxFinite,
            color: Colors.yellow,
            child: TabBarView(
              controller: _controller,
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
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              TextButton(onPressed: (){
                if(_controller.index>0){
                  _controller.animateTo(_controller.index-1);
                }
              }, child: Text("Previous>>>")),
              TextButton(onPressed: (){
                if(_controller.index<_controller.length-1){
                  _controller.animateTo(_controller.index+1);
                }
              }, child: Text("Next>>>")),
            ],
          )
        ],
      ),
    );
  }
}
