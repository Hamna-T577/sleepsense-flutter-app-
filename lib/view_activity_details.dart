import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
class view_activity_details extends StatefulWidget {
  const view_activity_details({super.key});

  @override
  State<view_activity_details> createState() => _view_sleep_detailsState();
}

class _view_sleep_detailsState extends State<view_activity_details> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_activity_details"),
        body: {"uid":prefs.getString('uid').toString()}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["activity_date"].toString(),
        joke["physical_activity"].toString(),
        joke["screen_time"].toString(),
        joke["daily_routine"].toString(),



      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View activity Details'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
      }, icon: Icon(Icons.arrow_back)),),



      body:

      Column(
        children: [



          Expanded(
            child: FutureBuilder(
              future: _getJokes(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {

                if (snapshot.data == null) {
                  return Container(
                    child: Center(
                      child: Text("Loading..."),
                    ),
                  );
                } else {

                  var filteredData = snapshot.data.where((item) {
                    return item.activity_date.toString().toLowerCase().contains(searchText) ||
                        item.physical_activity.toString().toLowerCase().contains(searchText) ||
                        item.screen_time.toString().toLowerCase().contains(searchText) ||
                        item.daily_routine.toString().toLowerCase().contains(searchText);


                  }).toList();

                  return ListView.builder(
                    itemCount: filteredData.length,
                    itemBuilder: (BuildContext context, int index) {

                      var i = filteredData[index];

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                SizedBox(height: 10),

                                _buildRow(
                                  "Activity Date:",
                                  i.activity_date.toString(),
                                ),

                                _buildRow(
                                  "Physical activity:",
                                  i.physical_activity.toString(),
                                ),

                                _buildRow(
                                  "screen_time:",
                                  i.screen_time.toString(),
                                ),

                                _buildRow(
                                  "daily_routine:",
                                  i.daily_routine.toString(),
                                ),


                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),



    );
  }


  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 5),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Joke {
  final String id;
  final String activity_date;

  final String physical_activity;
  final String screen_time;
  final String daily_routine;


  Joke(this.id, this.activity_date,this.physical_activity,this.screen_time,this.daily_routine);
//  print("hiiiii");
}