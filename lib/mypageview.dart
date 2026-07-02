import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:nokia/dashboard.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Mypageview extends StatefulWidget {
  const Mypageview({super.key});

  @override
  State<Mypageview> createState() => _MypageviewState();
}

class _MypageviewState extends State<Mypageview> {
  List<PageviewItem> pageviewItems = [
    PageviewItem(
      "Plan Your Day",
      "Plan your day by scheduling each events and set Reminders...!",
      "https://tse2.mm.bing.net/th/id/OIP.1dneRwuWAUr065Jd8-9zdQAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
    PageviewItem(
      "Pay Bills On Time",
      "Pay your bills on time, keep credit card payments upto date ...!",
      "https://tse2.mm.bing.net/th/id/OIP.1dneRwuWAUr065Jd8-9zdQAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
    PageviewItem(
      "Plan Events",
      "Plan your Events by Scheduling each events and set Reminders...!",
      "https://tse2.mm.bing.net/th/id/OIP.1dneRwuWAUr065Jd8-9zdQAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
  ];
  PageController _controller = PageController();
  int currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: Container(
                // color: Colors.grey,
                height: MediaQuery.heightOf(context) * .7,
                child: PageView.builder(
                  onPageChanged: (value) {
                    setState(() {
                      currentindex = value;
                    });
                  },
                  controller: _controller,
                  itemCount: pageviewItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      children: [
                        Image.network(
                          pageviewItems[index].image,
                          height: MediaQuery.heightOf(context) * .5,
                          width: MediaQuery.widthOf(context),
                          fit: .cover,
                        ),
                        Text(
                          pageviewItems[index].title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          pageviewItems[index].description,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: .center,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.heightOf(context) * .7 + 20,
              left: 10,
              right: 10,
              child: Container(
                // color: Colors.grey,
                height: 30,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: _controller, // PageController
                    count: pageviewItems.length,
                    effect: JumpingDotEffect(
                      activeDotColor: Colors.blue,
                      dotColor: Colors.grey,
                      dotHeight: 10,
                      dotWidth: 10,
                      spacing: 5.0,
                      radius: 20,
                    ), // your preferred effect
                  ),
                ),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: List.generate(
                //         pageviewItems.length,
                //             (index) =>Container(
                //       decoration: BoxDecoration(
                //         shape: BoxShape.circle,
                //           color:currentindex==index?Colors.blue:Colors.grey,
                //       ),
                //       width: 10,
                //       height: 10,
                //       margin: EdgeInsets.symmetric(horizontal: 5),
                //     )
                //   )
                // ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 10,
              right: 10,
              child: Container(
                height: 40,
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    TextButton(onPressed: () {
                      if (currentindex != 0) {
                        _controller.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.linear,
                        );
                      }
                    }, child: Text("previous")),
                    TextButton(
                      onPressed: () {
                        if (currentindex != pageviewItems.length - 1) {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.linear,
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Dashboard(),
                            ),
                          );
                        }
                      },
                      child: Text(
                        currentindex != pageviewItems.length - 1
                            ? "Next"
                            : "GetStarted",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageviewItem {
  final String title;
  final String description;
  final String image;
  PageviewItem(this.title, this.description, this.image);
}
