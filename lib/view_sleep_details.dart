import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
class view_sleep_details extends StatefulWidget {
  const view_sleep_details({super.key});

  @override
  State<view_sleep_details> createState() => _view_sleep_detailsState();
}

class _view_sleep_detailsState extends State<view_sleep_details> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_sleep_details"),
        body: {"uid":prefs.getString('uid').toString()}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["sleep_date"].toString(),
        joke["sleep_duration"].toString(),
        joke["bedtime"].toString(),
        joke["wakeup_time"].toString(),



      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View Sleep Details'),leading: IconButton(onPressed: (){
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
                    return item.sleep_date.toString().toLowerCase().contains(searchText) ||
                        item.sleep_duration.toString().toLowerCase().contains(searchText) ||
                        item.bedtime.toString().toLowerCase().contains(searchText) ||
                        item.wakeup_time.toString().toLowerCase().contains(searchText);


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
                                  "Sleep Date:",
                                  i.sleep_date.toString(),
                                ),

                                _buildRow(
                                  "Sleep_duration:",
                                  i.sleep_duration.toString(),
                                ),

                                _buildRow(
                                  "bed Time:",
                                  i.bedtime.toString(),
                                ),

                                _buildRow(
                                  "wakeup_time:",
                                  i.wakeup_time.toString(),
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
  final String sleep_date;

  final String sleep_duration;
  final String bedtime;
  final String wakeup_time;


  Joke(this.id, this.sleep_date, this.sleep_duration, this.bedtime,
      this.wakeup_time);
//  print("hiiiii");
}