// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class view_activity_details extends StatefulWidget {
//   const view_activity_details({super.key});
//
//   @override
//   State<view_activity_details> createState() => _view_sleep_detailsState();
// }
//
// class _view_sleep_detailsState extends State<view_activity_details> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_activity_details"),
//         body: {"uid":prefs.getString('uid').toString()}
//     );
//
//     var jsonData = json.decode(data.body);
//
//     List<Joke> jokes = [];
//     for (var joke in jsonData["message"]) {
//       print(joke);
//       Joke newJoke = Joke(
//         joke["id"].toString(),
//         joke["activity_date"].toString(),
//         joke["physical_activity"].toString(),
//         joke["screen_time"].toString(),
//         joke["daily_routine"].toString(),
//
//
//
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('View activity Details'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//
//
//       body:
//
//       Column(
//         children: [
//
//
//
//           Expanded(
//             child: FutureBuilder(
//               future: _getJokes(),
//               builder: (BuildContext context, AsyncSnapshot snapshot) {
//
//                 if (snapshot.data == null) {
//                   return Container(
//                     child: Center(
//                       child: Text("Loading..."),
//                     ),
//                   );
//                 } else {
//
//                   var filteredData = snapshot.data.where((item) {
//                     return item.activity_date.toString().toLowerCase().contains(searchText) ||
//                         item.physical_activity.toString().toLowerCase().contains(searchText) ||
//                         item.screen_time.toString().toLowerCase().contains(searchText) ||
//                         item.daily_routine.toString().toLowerCase().contains(searchText);
//
//
//                   }).toList();
//
//                   return ListView.builder(
//                     itemCount: filteredData.length,
//                     itemBuilder: (BuildContext context, int index) {
//
//                       var i = filteredData[index];
//
//                       return Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Card(
//                           elevation: 3,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                             side: BorderSide(color: Colors.grey.shade300),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 SizedBox(height: 10),
//
//                                 _buildRow(
//                                   "Activity Date:",
//                                   i.activity_date.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Physical activity:",
//                                   i.physical_activity.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "screen_time:",
//                                   i.screen_time.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "daily_routine:",
//                                   i.daily_routine.toString(),
//                                 ),
//
//
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   );
//                 }
//               },
//             ),
//           ),
//         ],
//       ),
//
//
//
//     );
//   }
//
//
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Flexible(
//             child: Text(
//               value,
//               style: TextStyle(
//                 color: Colors.grey.shade800,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Joke {
//   final String id;
//   final String activity_date;
//
//   final String physical_activity;
//   final String screen_time;
//   final String daily_routine;
//
//
//   Joke(this.id, this.activity_date,this.physical_activity,this.screen_time,this.daily_routine);
// //  print("hiiiii");
// }






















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

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _mint = Color(0xFF34d399);
  static const Color _rose = Color(0xFFff5c7a);

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage = "";
    var data = await http.post(
      Uri.parse(prefs.getString("ip").toString() + "/view_activity_details"),
      body: {"uid": prefs.getString('uid').toString()},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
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
      backgroundColor: _bgDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_bgDark, _bgMid, _bgEnd],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _topBar('Activity Records', 'Your daily activity logs'),
              _searchBar('Search activities, dates, routines...'),
              Expanded(
                child: FutureBuilder<List<Joke>>(
                  future: _getJokes(),
                  builder: (BuildContext context, AsyncSnapshot<List<Joke>> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return _loading();
                    }
                    if (snapshot.hasError) {
                      return _empty(
                        icon: Icons.cloud_off_rounded,
                        title: 'Could not load',
                        subtitle: 'Please check your connection and try again.',
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return _empty(
                        icon: Icons.directions_run_rounded,
                        title: 'No activity logs yet',
                        subtitle:
                        'Log your first activity to start tracking your day.',
                      );
                    }

                    var filteredData = snapshot.data!.where((item) {
                      return item.activity_date.toString().toLowerCase().contains(searchText) ||
                          item.physical_activity.toString().toLowerCase().contains(searchText) ||
                          item.screen_time.toString().toLowerCase().contains(searchText) ||
                          item.daily_routine.toString().toLowerCase().contains(searchText);
                    }).toList();

                    if (filteredData.isEmpty) {
                      return _empty(
                        icon: Icons.search_off_rounded,
                        title: 'No matches',
                        subtitle: 'Try a different search term.',
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                      itemCount: filteredData.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _buildActivityCard(filteredData[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Top bar ─────────────────────────────────────
  Widget _topBar(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => userhome()),
              );
            },
            icon: const Icon(Icons.arrow_back_rounded,
                color: Colors.white, size: 24),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.3)),
                const SizedBox(height: 1),
                Text(subtitle,
                    style: TextStyle(
                        color: Colors.white.withOpacity(.5),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Search bar ──────────────────────────────────
  Widget _searchBar(String hint) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(.1)),
      ),
      child: TextField(
        controller: searchController,
        onChanged: (v) => setState(() => searchText = v.toLowerCase()),
        style: const TextStyle(color: Colors.white, fontSize: 14),
        cursorColor: _cyan,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
          TextStyle(color: Colors.white.withOpacity(.35), fontSize: 13.5),
          prefixIcon: Icon(Icons.search_rounded,
              color: _cyan.withOpacity(.8), size: 20),
          suffixIcon: searchController.text.isEmpty
              ? null
              : IconButton(
            onPressed: () {
              searchController.clear();
              setState(() => searchText = "");
            },
            icon: Icon(Icons.close_rounded,
                color: Colors.white.withOpacity(.5), size: 18),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  // ── Activity card ───────────────────────────────
  Widget _buildActivityCard(Joke i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: date
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_violet.withOpacity(.9), _cyan.withOpacity(.7)],
                  ),
                  borderRadius: BorderRadius.circular(11),
                  boxShadow: [
                    BoxShadow(
                      color: _violet.withOpacity(.35),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.directions_run_rounded,
                    color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(i.activity_date,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -.2)),
                    const SizedBox(height: 1),
                    Text('Daily activity log',
                        style: TextStyle(
                            color: Colors.white.withOpacity(.5),
                            fontSize: 11,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Physical activity
          _infoBlock(
            icon: Icons.fitness_center_rounded,
            label: 'Physical Activity',
            value: i.physical_activity,
            color: _mint,
          ),
          const SizedBox(height: 10),

          // Screen time mini card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _rose.withOpacity(.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _rose.withOpacity(.25)),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: _rose.withOpacity(.2),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(Icons.phone_iphone_rounded,
                      color: _rose, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SCREEN TIME',
                          style: TextStyle(
                              color: _rose.withOpacity(.9),
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2)),
                      const SizedBox(height: 3),
                      Text(
                        i.screen_time.isEmpty
                            ? '—'
                            : '${i.screen_time} hours',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Daily routine
          _infoBlock(
            icon: Icons.event_note_rounded,
            label: 'Daily Routine',
            value: i.daily_routine,
            color: _violet,
          ),
        ],
      ),
    );
  }

  Widget _infoBlock({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 6),
              Text(label.toUpperCase(),
                  style: TextStyle(
                      color: color,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value.isEmpty ? '—' : value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ── Standard row (kept for compatibility) ──────
  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(.5),
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              (value.isEmpty || value == 'null') ? '—' : value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Loading / empty ─────────────────────────────
  Widget _loading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation(_cyan.withOpacity(.8)),
          ),
          const SizedBox(height: 14),
          Text('Loading activity records...',
              style: TextStyle(
                  color: Colors.white.withOpacity(.6),
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _empty({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.05),
                border: Border.all(color: Colors.white.withOpacity(.1)),
              ),
              child:
              Icon(icon, color: Colors.white.withOpacity(.4), size: 32),
            ),
            const SizedBox(height: 18),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white.withOpacity(.5),
                    fontSize: 13,
                    height: 1.5,
                    fontWeight: FontWeight.w500)),
          ],
        ),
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

  Joke(this.id, this.activity_date, this.physical_activity, this.screen_time,
      this.daily_routine);
}