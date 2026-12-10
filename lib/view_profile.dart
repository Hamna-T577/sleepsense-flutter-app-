import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';

import 'edit_profile.dart';
class view_profile extends StatefulWidget {
  const view_profile({super.key});

  @override
  State<view_profile> createState() => _view_profileState();
}

class _view_profileState extends State<view_profile> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";
  Joke? _currentProfile;

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/user_view_profile"),
        body: {"uid":prefs.getString('uid').toString()}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
          joke["id"].toString(),
          joke["name"],
          joke["email"].toString(),
          joke["phone"].toString(),
          joke["place"].toString(),
          joke["post"].toString(),
        joke["pin"].toString(),
        joke["lat"].toString(),
        joke["long"].toString(),
        joke["photo"].toString(),


      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile"),leading: IconButton(onPressed: (){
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
                    return item.name.toString().toLowerCase().contains(searchText) ||
                        item.email.toString().toLowerCase().contains(searchText) ||
                        item.phone.toString().toLowerCase().contains(searchText) ||
                        item.place.toString().toLowerCase().contains(searchText)||
                    item.pin.toString().toLowerCase().contains(searchText) ||
                    item.post.toString().toLowerCase().contains(searchText) ||
                    item.lat.toString().toLowerCase().contains(searchText) ||
                    item.long.toString().toLowerCase().contains(searchText) ||
                    item.photo.toString().toLowerCase().contains(searchText);

                  }).toList();
                  // Save the user's profile so the FAB can pass it to edit_profile
                  if (snapshot.data.isNotEmpty) {
                    _currentProfile = snapshot.data[0];
                  }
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
                                  "Name:",
                                  i.name.toString(),
                                ),

                                _buildRow(
                                  "Email:",
                                  i.email.toString(),
                                ),

                                _buildRow(
                                  "Phone:",
                                  i.phone.toString(),
                                ),

                                _buildRow(
                                  "Place:",
                                  i.place.toString(),
                                ),
                                _buildRow(
                                  "Post:",
                                  i.post.toString(),
                                ), _buildRow(
                                  "Pin:",
                                  i.pin.toString(),
                                ),
                                ElevatedButton(onPressed: () async{
                                  SharedPreferences sh=await SharedPreferences.getInstance();

// 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
                                  final String ipfsUrl = "https://www.google.com/maps/?q=${i.lat.toString()},${i.long.toString()}";

// ✅ Convert the string to a Uri object (required by url_launcher)
                                  final Uri uri = Uri.parse(ipfsUrl);

// 🔍 Check if the URL can be launched
                                  if (await canLaunchUrl(uri)) {
// 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
                                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                                  } else {
// ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
                                  throw '❌ Could not launch $ipfsUrl';
                                  }
                                }, child: Text("Track Location")),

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

      // floatingActionButton: FloatingActionButton(
      //   child: Icon(Icons.add),
      //   onPressed: () {
      //     Navigator.push(context, MaterialPageRoute(
      //         builder: (context)=>edit_profile(
      //         )));
      //   },
      //
      // ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.edit),   // ← was Icons.add
        onPressed: () async {
          if (_currentProfile == null) return;
          // Wait for edit_profile to finish, then refresh this page
          await Navigator.push(context, MaterialPageRoute(
            builder: (context) => edit_profile(profile: _currentProfile!),
          ));
          if (mounted) setState(() {});   // triggers FutureBuilder to reload
        },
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
  final String name;

  final String email;
  final String phone;
  final String place;
  final String post;
  final String pin;
  final String lat;
  final String long;
  final String photo;






  Joke(this.id,this.name,this.email,this.phone,this.place,this.post,this.pin,this.lat,this.long,this.photo);
//  print("hiiiii");
}