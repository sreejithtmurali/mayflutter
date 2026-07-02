import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mycarousal extends StatefulWidget {
  const Mycarousal({super.key});

  @override
  State<Mycarousal> createState() => _MycarousalState();
}

class _MycarousalState extends State<Mycarousal> {

  List<String> urls=[
    "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0",
    "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0"
    "https://th.bing.com/th?id=ORMS.71d2039a7f7802c7d4eda1369f3b6a96&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1.25&p=0"
    "https://th.bing.com/th?id=ORMS.e738a193b3147f642dce2f4b9d38295f&pid=Wdp&w=612&h=304&qlt=90&c=1&rs=1&dpr=1&p=0"
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Carousal"),
      ),
      body:
      CarouselSlider.builder(
        itemCount: urls.length,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(10),
                image: DecorationImage(image: NetworkImage("${urls[itemIndex]}"),fit: .cover)
              ),
            ),
          options: CarouselOptions(
            height: MediaQuery.heightOf(context)/4,
            aspectRatio: 16/9,
            viewportFraction: .8,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            autoPlayAnimationDuration: Duration(milliseconds: 800),
            autoPlayCurve: Curves.easeInOut,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
            onPageChanged: null,
            scrollDirection: Axis.horizontal,
          )
      ),

    );
  }
}
