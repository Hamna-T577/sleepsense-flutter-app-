import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
import 'package:sleepsense/view_activity_details.dart';
import 'package:sleepsense/view_sleep_details.dart';
class add_activity_details extends StatefulWidget {
  const add_activity_details({super.key});

  @override
  State<add_activity_details> createState() => _add_sleep_detailsState();
}

class _add_sleep_detailsState extends State<add_activity_details> {
  final activity_date=TextEditingController();
  final physical_activity=TextEditingController();
  final screen_time=TextEditingController();
  final daily_routine=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add activity Details'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [

        TextField(controller: activity_date,
          decoration: InputDecoration(
            hintText: 'activity date',
            border: OutlineInputBorder(),
          ),),

        TextField(controller: physical_activity,
          decoration: InputDecoration(
            hintText: 'Physical Activity',
            border: OutlineInputBorder(),
          ),),
          TextField(controller: screen_time,
            decoration: InputDecoration(
              hintText: 'Screen time',
              border: OutlineInputBorder(),
            ),),
          TextField(controller: daily_routine,
              decoration: InputDecoration(
                hintText: 'Daily Routine',
                border: OutlineInputBorder(),
              ),),


        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_activity_details'),

            body:{
            'uid':sh.getString('uid').toString(),
            'activity_date':activity_date.text,
            'physical_activity':physical_activity.text,
            'screen_time':screen_time.text,
            'daily_routine':daily_routine.text,
          },);
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Successfully Added'),),);
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_activity_details()));

          }
          else{
            ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Doesnot Added'),),);
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_activity_details()));
          }


        }, child: Text('Submit'))

      ],
      ),),

    );
  }
}
