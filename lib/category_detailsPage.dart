import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nokia/Mylistview.dart';

class CategoryDetailspage extends StatefulWidget {
  Category category;
  CategoryDetailspage({super.key, required this.category});

  @override
  State<CategoryDetailspage> createState() => _CategoryDetailspageState();
}

class _CategoryDetailspageState extends State<CategoryDetailspage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.category.catanme}")),
      body: Image.network(
        "${widget.category.catimage}",
        width: MediaQuery.widthOf(context),
        height: 300,
        fit: .contain,
      ),
    );
  }
}
