import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class Mypermissionhanler extends StatefulWidget {
  const Mypermissionhanler({super.key});

  @override
  State<Mypermissionhanler> createState() => _MypermissionhanlerState();
}

class _MypermissionhanlerState extends State<Mypermissionhanler> {
  Future<void> requestpermission() async {
    PermissionStatus locationpermission = await Permission.location.request();
    if (locationpermission.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("granded"), backgroundColor: Colors.green),
      );
    }
    if (await Permission.location.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  @override
  void initState() {
    requestpermission();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Icon(Icons.location_city)));
  }
}
