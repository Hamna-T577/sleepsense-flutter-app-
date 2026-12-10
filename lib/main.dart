import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/login.dart';
import 'package:sleepsense/register.dart';
void main(){
  runApp(first());
}
class first extends StatelessWidget {
  const first({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: second(),);
  }
}
class second extends StatefulWidget {
  const second({super.key});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  final ip=TextEditingController(text: '192.168.29.77');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(children: [
        TextField(controller: ip,
        decoration: InputDecoration(
          hintText: 'Enter ip',
          border: OutlineInputBorder()
        ),),
        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          sh.setString('ip', 'http://${ip.text}:8000/myapp');
          Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
        }, child: Text("Submit")),

      ],),),
    );
  }
}

