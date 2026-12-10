import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
class add_complaint extends StatefulWidget {
  const add_complaint({super.key});

  @override
  State<add_complaint> createState() => _add_complaintState();
}

class _add_complaintState extends State<add_complaint> {
  final complaint=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Complaint'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
      }, icon: Icon(Icons.arrow_back)),),

      body: Center(child: Column(children: [
        TextField(controller: complaint,
        decoration: InputDecoration(
          hintText: "ADD Complaint",
          border: OutlineInputBorder(),
        ),),
        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_complaint'),


              body:{
            'uid':sh.getString('uid').toString(),
            'complaint':complaint.text,

          },);
          var decoded=jsonDecode(data.body);
          if(decoded['status']=='ok'){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
            SnackBar(content: Text('Complaint added successfully'),);
          }
          else{
            SnackBar(content: Text('Complaint Not Added'),);
          }
        }, child: Text('Submit'))
      ],),),

    );
  }
}
