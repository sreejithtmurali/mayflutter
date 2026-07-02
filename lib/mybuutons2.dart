import 'package:flutter/material.dart';

class Mybuutons2 extends StatefulWidget {
  const Mybuutons2({super.key});

  @override
  State<Mybuutons2> createState() => _Mybuutons2State();
}

class _Mybuutons2State extends State<Mybuutons2> {
  String? groupvalue;
  String ?selected_country;
  List<String>countries=["India","America","Russia","Pakistan","Srilanka","china","Brazil"];


  List<String>menuitems=["Profile","Settings","About","Logout"];
  String ?selectedmenu;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          RadioGroup(
            groupValue: groupvalue,
            onChanged: (String? value) {
              setState(() {
                groupvalue = value;
              });
            },
            child: Row(
              children: [
                Radio(value: "Male"),
                Text("Male"),
                SizedBox(width: 4),
                Radio(value: "Female"),
                Text("Female"),
                SizedBox(width: 4),
                Radio(value: "Others"),
                Text("Others"),
                SizedBox(width: 4),
              ],
            ),
          ),
          RadioGroup(
            groupValue: groupvalue,
            onChanged: (value) {
              setState(() {
                groupvalue = value;
              });
            },
            child: Column(
              children: [
                RadioListTile(
                  value: "Male",
                  title: Text("Male"),
                  subtitle: Text("gender=male"),
                ),
                RadioListTile(
                  value: "Female",
                  title: Text("Female"),
                  subtitle: Text("gender=female"),
                ),
                RadioListTile(
                  value: "Others",
                  title: Text("Others"),
                  subtitle: Text("gender=others"),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadiusGeometry.circular(10)
            ),
            child: DropdownButton<String>(
                value:selected_country,
                isExpanded: true,
                underline:const SizedBox(),
                icon:const Icon(Icons.arrow_circle_down_sharp) ,
                // items: [
                //   DropdownMenuItem(child: Text("India"),value: "India",),
                //   DropdownMenuItem(child: Text("America"),value: "America",),
                //   DropdownMenuItem(child: Text("Russia"),value: "Russia",),
                // ],
                items: countries.map((country){return DropdownMenuItem(child: Text("$country"),value: country,);}).toList(),

                onChanged: (String? value) {
                  setState(() {
                    selected_country=value;
                  });
                },
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value){
               setState(() {
                 selectedmenu=value;
               });
               // switch(value){
               //   case "Profile":print("Profile");break;
               //   case "Settings":print("Settings");break;
               //   case "About":print("About");break;
               //   case "Logout":print("Logout");break;
               //   default:print("unknown option");
               // }
            },
            icon: Icon(Icons.more_outlined),
            itemBuilder: (BuildContext context)
            {
              return menuitems.map((item)=>PopupMenuItem(child: Text("$item"),value: item,)).toList();

          },)

        ],
      ),
    );
  }
}
