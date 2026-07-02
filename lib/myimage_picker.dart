import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyimagePicker extends StatefulWidget {
  const MyimagePicker({super.key});

  @override
  State<MyimagePicker> createState() => _MyimagePickerState();
}

class _MyimagePickerState extends State<MyimagePicker> {
  XFile? image;
  ImagePicker _imagePicker = ImagePicker();

  Future<void> captureimage() async {
    final data = await _imagePicker.pickImage(source: ImageSource.camera);
    if (data != null) {
      setState(() {
        image = data;
      });
    }
  }

  Future<void> pickfrom_gallary() async {
    final data = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (data != null) {
      setState(() {
        image = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          Center(
            child: Container(
              width: 300,
              height: 200,
              color: Colors.grey.shade400,

              child: image == null
                  ? Center(child: Icon(Icons.image, size: 100))
                  : Image.file(File(image!.path), fit: .cover),
            ),
          ),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
            TextButton(onPressed: (){
              pickfrom_gallary();
            }, child: Text("Pick Image")),
              TextButton(onPressed: (){
                captureimage();
              }, child: Text("Capture Image")),
          ],)
        ],
      ),
    );
  }
}
