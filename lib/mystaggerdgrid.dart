import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid/flutter_staggered_grid.dart';

class Mystaggerdgrid extends StatefulWidget {
  const Mystaggerdgrid({super.key});

  @override
  State<Mystaggerdgrid> createState() => _MystaggerdgridState();
}

class _MystaggerdgridState extends State<Mystaggerdgrid> {
  List<String> urls = [
    "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0"
        "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0"
        "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0",
    "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0"
        "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0"
        "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0",
    "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0"
        "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0"
        "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _quiltedview());
  }

  Widget? _staticgrid() {
    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      children: [
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: Container(color: Colors.red),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 1,
          child: Container(color: Colors.green),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 1,
          mainAxisCellCount: 1,
          child: Container(color: Colors.yellow),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 1,
          mainAxisCellCount: 1,
          child: Container(color: Colors.black),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 4,
          mainAxisCellCount: 1,
          child: Container(color: Colors.blue),
        ),
      ],
    );
  }

  Widget _masonry() {
    return MasonryGridView.count(
      itemCount: urls.length,
      crossAxisCount: 4,
      mainAxisSpacing: 10,
      crossAxisSpacing: 4,
      itemBuilder: (context, index) {
        return SizedBox(
          height: (index % 5 + 1) * 100,
          child: Image.network(urls[index], width: .maxFinite, fit: .fitHeight),
        );
      },
    );
  }

  Widget _quiltedview() {
    return GridView.custom(
      gridDelegate: SliverQuiltedGridDelegate(
        crossAxisCount: 4,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        repeatPattern: QuiltedGridRepeatPattern.inverted,
        pattern: const [
          QuiltedGridTile(2, 2),
          QuiltedGridTile(1, 1),
          QuiltedGridTile(1, 1),
          QuiltedGridTile(1, 2),
        ],
      ),
      childrenDelegate: SliverChildBuilderDelegate(
        childCount: urls.length,
        (context, index) => Image.network(urls[index], width: .maxFinite, fit: .cover),
      ),
    );
  }
}
