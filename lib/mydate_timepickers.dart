import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class MydateTimepickers extends StatefulWidget {
  const MydateTimepickers({super.key});

  @override
  State<MydateTimepickers> createState() => _MydateTimepickersState();
}

class _MydateTimepickersState extends State<MydateTimepickers> {

  TextEditingController datectlr=TextEditingController();
  TextEditingController timectlr=TextEditingController();
  Future<void> showdatepicker() async {
    DateTime? _pickeddate=await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1947),
        lastDate: DateTime(2100)
    );
    if(_pickeddate!=null){
      setState(() {
        datectlr.text=DateFormat('dd-MM-yyyy').format(_pickeddate);
      });
    }
  }
   Future<void> showtimepicker() async {
    TimeOfDay? pickedtime=await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now()
    );
    if(pickedtime!=null){
      final formatedTime=pickedtime.format(context);
      setState(() {
        timectlr.text=formatedTime;
      });
    }
   }
   late FToast fToast;

  @override
  void initState() {
    // TODO: implement initState
    fToast=FToast();
    fToast.init(context);
  }

  void show_toast_msg(String msg){
    fToast.showToast(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey.shade600,
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          child: Text("$msg")
      ),
      gravity: ToastGravity.TOP_RIGHT,
      toastDuration: Duration(seconds: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              TextField(
                onTap: showdatepicker,
                // onChanged: (v){
                //   print(v);
                // },
                // onSubmitted:  (v){
                //   print(v);
                // },
                readOnly: true,
                controller: datectlr,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "pick date"
                ),
              ),
              SizedBox(height: 10,),
              TextField(
                onTap: showtimepicker,
                readOnly: true,
                controller: timectlr,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "pick Time"
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                show_toast_msg("hai this is toast");
              }, child: Text("Show Toast"))
            ],
          ),
        ),
      ),
    );
  }
}
