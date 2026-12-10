import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
import 'package:sleepsense/view_sleep_details.dart';
class add_sleep_details extends StatefulWidget {
  const add_sleep_details({super.key});

  @override
  State<add_sleep_details> createState() => _add_sleep_detailsState();
}

class _add_sleep_detailsState extends State<add_sleep_details> {
  final sleep_date=TextEditingController();
  final bedtime=TextEditingController();
  final wakeup_time=TextEditingController();
  final sleep_duration=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Sleep Details'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [

        TextField(controller: sleep_date,
          decoration: InputDecoration(
            hintText:  'Sleep Date (YYYY-MM-DD)',
            border: OutlineInputBorder(),
          ),),

        TextField(controller: bedtime,
          decoration: InputDecoration(
            hintText: 'Bedtime (HH:mm)',
            border: OutlineInputBorder(),
          ),),
          TextField(controller: wakeup_time,
            decoration: InputDecoration(
              hintText: 'Wake-up Time (HH:mm)',
              border: OutlineInputBorder(),
            ),),
        TextField(
          controller: sleep_duration,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: 'Sleep Duration in hours (e.g. 7.5)',
            border: OutlineInputBorder(),
          ),
        ),

        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_sleep_details'),

            body:{
            'uid':sh.getString('uid').toString(),
            'sleep_date':sleep_date.text,
            'bedtime':bedtime.text,
            'wakeup_time':wakeup_time.text,
            'sleep_duration':sleep_duration.text,
          },);
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            SnackBar(content: Text('Successfully Added'),);
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_sleep_details()));

          }
          else{
            SnackBar(content: Text('Doesnot Added'),);
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_sleep_details()));
          }


        }, child: Text('Submit'))

      ],
      ),),

    );
  }
}
