import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Myalerts extends StatefulWidget {
  const Myalerts({super.key});

  @override
  State<Myalerts> createState() => _MyalertsState();
}

class _MyalertsState extends State<Myalerts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  isDismissible: false,
                  backgroundColor: Colors.white70,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(20),
                  ),
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      width: MediaQuery.widthOf(context),
                      height: 200,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.close),
                      ),
                    );
                  },
                );
              },
              child: Text("Show Bottom Sheet"),
            ),
            ElevatedButton(
              onPressed: () {
                showsimpleAlert(
                  context,
                  title: "exit",
                  message: "sure want to exit",
                  onPositve: () {},
                  onNegative: () {},
                  oncancel: () {},
                );
              },
              child: Text("Simple Alert"),
            ),
            ElevatedButton(
              onPressed: () async {
                var result = await ConfirmAlert(context);
                if (mounted) {
                  if (result == ConfirmAction.Accept) {
                    print("Accepted::${result!.name}");
                  } else {
                    print("Rejected::${result!.name}");
                  }
                }
              },
              child: Text("Confirm Alert"),
            ),

            ElevatedButton(onPressed: () async {
              var result = await OptionsAlert(context);
              if (mounted) {
                   print("Option $result is selected");
              }
            }, child: Text("options Alert")),
            ElevatedButton(onPressed: (){
              showTextFieldAlert(context);
            }, child: Text("Textfield alert"))
          ],
        ),
      ),
    );
  }
}

void showsimpleAlert(
  BuildContext context, {
  required String title,
  required String message,
  Function()? onPositve,
  Function()? onNegative,
  Function()? oncancel,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("$title"),
        content: Text("$message"),
        actions: [
          TextButton(onPressed: onPositve, child: Text("Yes")),
          TextButton(onPressed: onNegative, child: Text("No")),
          TextButton(onPressed: oncancel, child: Text("Cancel")),
        ],
      );
    },
  );
}

enum ConfirmAction { Accept, Reject }

Future<ConfirmAction?> ConfirmAlert(BuildContext context) {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Terms and  conditions...!"),
        content: Text("Accept all to continue..."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(ConfirmAction.Accept);
            },
            child: Text("Accept"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(ConfirmAction.Reject);
            },
            child: Text("Reject"),
          ),
        ],
      );
    },
  );
}

Future<String?> OptionsAlert(BuildContext context) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return SimpleDialog(
        title: Text("Choose an Option"),
        children: [
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop("Camera");
            },
            child: Text("Camera"),
          ),
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop("Gallery");
            },
            child: Text("Gallery"),
          ),
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop("Documents");
            },
            child: Text("Documents"),
          ),
        ],
      );
    },
  );
}

void showTextFieldAlert(BuildContext context)
{
  TextEditingController phone=TextEditingController();
   showDialog(context: context,
    builder: (BuildContext context) {
    return AlertDialog(
      title: Text("Verify Phone"),
      content: Container(
        height: 300,
        child: Column(
          children: [
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Phone"
              ),
            ),
            SizedBox(height: 20,),
            TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Phone"
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              // Navigator.pop(context,phone.text);
              Navigator.pop(context);
            }, child: Text("Submit"))
          ],
        ),
      ),
    );
    },);
}
