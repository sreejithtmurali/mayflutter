import 'package:flutter/material.dart';

class Myimages extends StatelessWidget {
  const Myimages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
             Container(
               height: 100,
               width: 100,
               color: Color(0xffd51c1c),
               child: Text("data"),
             ),

             SizedBox(
               height: 100,
               width: 100,
               child: Image.network(
                  "https://img-s-msn-com.akamaized.net/tenant/amp/entityid/AA1S4gLG.img?w=612&h=304&q=60&m=6&f=jpg&u=t",
                  fit: .cover,
                ),
             ),

             SizedBox(
               width: 100,
               height: 100,
               child: Icon(Icons.face),
             ),
            Image(
              image: NetworkImage("https://th.bing.com/th?id=ORMS.2167e1465cb6d5b7fcc52b374a14993f&pid=Wdp&w=268&h=140&qlt=90&c=1&rs=1&dpr=1&p=0"),
              fit: .cover,
              height: 200,
              width: 100,
            ),
            SizedBox(height: 10,),
            CircleAvatar(
              backgroundImage: NetworkImage("https://th.bing.com/th?id=ORMS.2167e1465cb6d5b7fcc52b374a14993f&pid=Wdp&w=268&h=140&qlt=90&c=1&rs=1&dpr=1&p=0"),
              radius: 100,
            ),
            Image.asset(
              "assets/images/mio.jpg",
              height: 100,width: 100,fit: .cover,),
            Image(
              image: AssetImage("assets/images/mio.jpg"),
              fit: .cover,
              height: 100,
              width: 100,
            ),
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/mio.jpg"),
              radius: 100,
            )


          ],
        ),
      ),
    );
  }
}
