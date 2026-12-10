import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/register.dart';
import 'package:sleepsense/userhome.dart';
class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final username=TextEditingController();
  final password=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login'),),
      body: Center(child: Column(children: [
        TextField(controller: username,
        decoration: InputDecoration(
          hintText: 'Username',
          border: OutlineInputBorder(),
        ),),
        TextField(controller: password,
          decoration: InputDecoration(
            hintText: "Password",
            border: OutlineInputBorder(),
          ),),
        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/user_login'),

              body :{
            'username':username.text,
            'password':password.text,
              });

            var decoded=jsonDecode(data.body);
              if(decoded['status']=='ok'){
                sh.setString('uid', decoded['uid']).toString();
                Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
              }
              // else if(decoded['status']=='doesnot exists'){
              //     _showSnack('Doesnot exists',Color:red);
              // }
              // else if(decoded['status']=='Enter Valid data'){
              //
              // }
              // else{
              //
              // }


              }, child: Text('Login')),
        ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>register()));
        }, child: Text('Register')),

      ],),),
    );
  }
}
