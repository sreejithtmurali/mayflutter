import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mydatatable extends StatefulWidget {
  const Mydatatable({super.key});

  @override
  State<Mydatatable> createState() => _MydatatableState();
}

class _MydatatableState extends State<Mydatatable> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Data Table")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: DataTable(
          headingRowHeight: 60,
          dataRowMinHeight: 40,
          columnSpacing: 30,
          horizontalMargin: 20,
          border: TableBorder.all(
            width: 1,
            color: Colors.black
          ),
          columns: [
            DataColumn(label: Text("ID")),
            DataColumn(label: Text("Name")),
            DataColumn(label: Text("Age")),
          ],
          rows: [
            DataRow(
                cells: [
              DataCell(Text("1"),onTap: (){}),
              DataCell(Text("Sreejith")),
              DataCell(Text("33")),
            ]),
            DataRow(cells: [
              DataCell(Text("2")),
              DataCell(Text("Snju")),
              DataCell(Text("33")),
            ]),
            DataRow(cells: [
              DataCell(Text("3")),
              DataCell(Text("sam")),
              DataCell(Text("33")),
            ])
          ],
        ),
      ),
    );
  }
}
