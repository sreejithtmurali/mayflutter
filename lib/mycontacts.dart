import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_contacts/models/contact/contact.dart';

class Mycontacts extends StatefulWidget {
  const Mycontacts({super.key});

  @override
  State<Mycontacts> createState() => _MycontactsState();
}

class _MycontactsState extends State<Mycontacts> {
  List<Contact> contacts = [];
  StreamSubscription? _sub;
  bool _denied = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initdata();
  }

  Future<void> _initdata() async {
    final status = await FlutterContacts.permissions.request(PermissionType.readWrite);
    if (status != PermissionStatus.granted && status != PermissionStatus.limited) {
      setState(() {
        _denied = false;
      });
    }
    _sub = FlutterContacts.onContactChange.listen((event) {_loadContacts();});
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final contactlist = await FlutterContacts.getAll(
      properties: {ContactProperty.photoThumbnail, ContactProperty.name},
    );
    if(contactlist!=null && contactlist.isNotEmpty){
      setState(() {
        contacts=contactlist;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:_body() ,
    );
  }
  Widget _body(){
    if(_denied){
      return Center(child: Text("Permission Denied"),);
    }
    if(contacts.isEmpty || contacts==null){
      return Center(child: Text("No Contacts Found"),);
    }

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
            leading: CircleAvatar(child: Text("${contacts[index]!.displayName![0]}"),),
             title: Text("${contacts[index]!.displayName}"),
            // subtitle: Text("${contacts[index]!.phones[0].number}"),
        );
      }
    );
  }
}
