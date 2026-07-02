import 'package:flutter/material.dart';

class Mybuttons extends StatefulWidget {
  const Mybuttons({super.key});

  @override
  State<Mybuttons> createState() => _MybuttonsState();
}

class _MybuttonsState extends State<Mybuttons> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          ElevatedButton(
            onPressed: () {
              print("clicked");
            },
            child: Text("Login"),
          ),

          ElevatedButton(onPressed: null, child: Text("Login")),
          SizedBox(
            // width: 300,
            // width:double.maxFinite ,
            // width:double.infinity ,
            width: MediaQuery.widthOf(context),
            height: 45,
            child: ElevatedButton(onPressed: () {}, child: Text("Register")),
          ),
          ElevatedButton(
            onPressed: () {},
            child: Text("Register"),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.deepPurple),
              //fg color(textcolor)
              foregroundColor: WidgetStatePropertyAll(Colors.white),
              shadowColor: WidgetStatePropertyAll(Colors.black),
              //projection
              elevation: WidgetStatePropertyAll(5),
              //child spacing
              padding: WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 30, vertical: 5),
              ),
              //min/ maximum size
              minimumSize: WidgetStatePropertyAll(Size(200, 45)),
              fixedSize: WidgetStatePropertyAll(Size(250, 45)),
              maximumSize: WidgetStatePropertyAll(Size(300, 45)),
              side: WidgetStatePropertyAll(
                BorderSide(color: Colors.yellow, width: 3),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(23),
                ),
              ),
              overlayColor: WidgetStatePropertyAll(
                Colors.red.withValues(alpha: .2),
              ),
              alignment: Alignment.center,
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: Text("data"),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(200, 45),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            label: Text("Logout"),
            icon: Icon(Icons.settings_power_rounded),
            iconAlignment: IconAlignment.end,
            style: ElevatedButton.styleFrom(
              minimumSize: Size(200, 45),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
          ),

          OutlinedButton(
            onPressed: () {},
            onLongPress: () {},
            child: Text("Register"),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(200, 45),
              foregroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
          ),
          OutlinedButton.icon(
            onPressed: () {},
            onLongPress: () {},
            label: Text("Register"),
            icon: Icon(Icons.login),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(200, 45),
              foregroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
          ),
          TextButton(onPressed: () {}, child: Text("ForgotPassword?")),
          TextButton.icon(
            onPressed: () {},
            label: Text("ForgotPassword"),
            icon: Icon(Icons.question_mark, size: 14),
            iconAlignment: IconAlignment.end,
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite, color: Colors.red),
            tooltip: "Add to fav",
          ),

          Tooltip(message: "User Profile", child: Icon(Icons.person)),
          IconButton.filled(
            onPressed: () {},
            icon: Icon(Icons.favorite, color: Colors.red),
            tooltip: "Add to fav",
          ),

          FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
          FloatingActionButton(
            onPressed: () {},
            child: Text("ADD"),
            backgroundColor: Colors.yellow,
            foregroundColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
