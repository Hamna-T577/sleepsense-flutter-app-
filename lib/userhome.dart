import 'package:flutter/material.dart';
import 'package:sleepsense/add_activity_details.dart';
import 'package:sleepsense/view_activity_details.dart';
import 'package:sleepsense/view_profile.dart';
import 'package:sleepsense/view_reply.dart';
import 'package:sleepsense/view_sleep_details.dart';
import 'package:sleepsense/ai/view_ai_fatigue_reports.dart';
import 'add_complaint.dart';
import 'add_sleep_details.dart';
class userhome extends StatefulWidget {
  const userhome({super.key});

  @override
  State<userhome> createState() => _userhomeState();
}

class _userhomeState extends State<userhome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Userhome'),),
      drawer: Drawer(
        child: Column(children: [
          ListTile(title: Text("home"), onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
          },),
          ListTile(title: Text('Profile'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_profile()));
          },),
          ListTile(title: Text('add sleep details'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_sleep_details()));
          },),
          ListTile(title: Text('view sleep details'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_sleep_details()));
          },),
          ListTile(title: Text('add activity details'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_activity_details()));
          },),
          ListTile(title: Text('view activity details'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_activity_details()));
          },),
          ListTile(title: Text('Add complaint'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_complaint()));
          },),
          ListTile(title: Text('View complaint reply'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_reply()));
          },),


          ListTile(
            leading: Icon(Icons.analytics),
            title: Text('View AI Fatigue Reports'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ViewAiFatigueReports(),
                ),
              );
            },
          ),


        ],),


        ),

      );



  }
}
