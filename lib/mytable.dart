import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTableView extends StatefulWidget {
  const MyTableView({super.key});

  @override
  State<MyTableView> createState() => _MyTableViewState();
}

class _MyTableViewState extends State<MyTableView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TableView")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Table(
          border: TableBorder.all(color: Colors.grey, width: .5),
          columnWidths: {
            // 0:FixedColumnWidth(50),
            // 1:FixedColumnWidth(150),
            // 2:FixedColumnWidth(100),
            0:FlexColumnWidth(1),
            1:FlexColumnWidth(4),
            2:FlexColumnWidth(2),
          },
          children: [
            TableRow(
              children: [
                Center(child: Text("ID")),
                Center(child: Text("Name")),
                Center(child: Text("Age")),
              ],
            ),
            TableRow(
              children: [
                Center(child: Text("1")),
                Center(child: Text("Sreejith")),
                Center(child: Text("33")),
              ],
            ),
            TableRow(
              children: [
                Center(child: Text("2")),
                Center(child: Text("Ajith")),
                Center(child: Text("33")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
