import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
class view_reply extends StatefulWidget {
  const view_reply({super.key});

  @override
  State<view_reply> createState() => _view_replyState();
}

class _view_replyState extends State<view_reply> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_reply"),
        body: {"uid":prefs.getString('uid').toString()}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["complaint"].toString(),
        joke["complaint_date"].toString(),
        joke["reply"].toString(),
        joke["reply_date"].toString(),



      );
      jokes.add(newJoke);
    }
    return jokes;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View Reply'),leading: IconButton(onPressed: (){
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
                    return item.complaint.toString().toLowerCase().contains(searchText) ||
                        item.complaint_date.toString().toLowerCase().contains(searchText) ||
                        item.reply.toString().toLowerCase().contains(searchText) ||
                        item.reply_date.toString().toLowerCase().contains(searchText);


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
                                  "Complaint:",
                                  i.complaint.toString(),
                                ),

                                _buildRow(
                                  "complaint_date:",
                                  i.complaint_date.toString(),
                                ),

                                _buildRow(
                                  "reply:",
                                  i.reply.toString(),
                                ),

                                _buildRow(
                                  "reply_date:",
                                  i.reply_date.toString(),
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
  final String complaint;

  final String complaint_date;
  final String reply;
  final String reply_date;


  Joke(this.id, this.complaint, this.complaint_date, this.reply,this.reply_date,
      );
//  print("hiiiii");
}