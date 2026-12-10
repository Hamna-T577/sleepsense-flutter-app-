// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class view_sleep_details extends StatefulWidget {
//   const view_sleep_details({super.key});
//
//   @override
//   State<view_sleep_details> createState() => _view_sleep_detailsState();
// }
//
// class _view_sleep_detailsState extends State<view_sleep_details> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_sleep_details"),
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
//         joke["sleep_date"].toString(),
//         joke["sleep_duration"].toString(),
//         joke["bedtime"].toString(),
//         joke["wakeup_time"].toString(),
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
//       appBar: AppBar(title: Text('View Sleep Details'),leading: IconButton(onPressed: (){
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
//                     return item.sleep_date.toString().toLowerCase().contains(searchText) ||
//                         item.sleep_duration.toString().toLowerCase().contains(searchText) ||
//                         item.bedtime.toString().toLowerCase().contains(searchText) ||
//                         item.wakeup_time.toString().toLowerCase().contains(searchText);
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
//                                   "Sleep Date:",
//                                   i.sleep_date.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Sleep_duration:",
//                                   i.sleep_duration.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "bed Time:",
//                                   i.bedtime.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "wakeup_time:",
//                                   i.wakeup_time.toString(),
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
//   final String sleep_date;
//
//   final String sleep_duration;
//   final String bedtime;
//   final String wakeup_time;
//
//
//   Joke(this.id, this.sleep_date, this.sleep_duration, this.bedtime,
//       this.wakeup_time);
// //  print("hiiiii");
// }



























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

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _mint = Color(0xFF34d399);
  static const Color _amber = Color(0xFFffb020);

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage = "";
    var data = await http.post(
      Uri.parse(prefs.getString("ip").toString() + "/view_sleep_details"),
      body: {"uid": prefs.getString('uid').toString()},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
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
              _topBar('Sleep Records', 'Your last-night logs & history'),
              _searchBar('Search dates, durations, times...'),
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
                        icon: Icons.bedtime_outlined,
                        title: 'No sleep records yet',
                        subtitle: 'Log your first night to start tracking sleep.',
                      );
                    }

                    var filteredData = snapshot.data!.where((item) {
                      return item.sleep_date.toString().toLowerCase().contains(searchText) ||
                          item.sleep_duration.toString().toLowerCase().contains(searchText) ||
                          item.bedtime.toString().toLowerCase().contains(searchText) ||
                          item.wakeup_time.toString().toLowerCase().contains(searchText);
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
                        return _buildSleepCard(filteredData[index]);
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

  // ── Sleep card ──────────────────────────────────
  Widget _buildSleepCard(Joke i) {
    final durationStr = i.sleep_duration;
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
          // Header: date + duration badge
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
                child: const Icon(Icons.nights_stay_rounded,
                    color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(i.sleep_date,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -.2)),
                    const SizedBox(height: 1),
                    Text('Sleep session',
                        style: TextStyle(
                            color: Colors.white.withOpacity(.5),
                            fontSize: 11,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(
                  color: _amber.withOpacity(.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _amber.withOpacity(.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.hourglass_bottom_rounded,
                        color: _amber, size: 12),
                    const SizedBox(width: 5),
                    Text('$durationStr h',
                        style: const TextStyle(
                            color: _amber,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Bedtime / Wake-up mini cards
          Row(
            children: [
              Expanded(
                child: _miniStat(
                  icon: Icons.nightlight_round,
                  label: 'BEDTIME',
                  value: i.bedtime.isEmpty ? '—' : i.bedtime,
                  color: _violet,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _miniStat(
                  icon: Icons.wb_sunny_outlined,
                  label: 'WAKE UP',
                  value: i.wakeup_time.isEmpty ? '—' : i.wakeup_time,
                  color: _amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildRow("Duration", '$durationStr hours'),
        ],
      ),
    );
  }

  Widget _miniStat({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 5),
              Text(label,
                  style: TextStyle(
                      color: color,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2)),
            ],
          ),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -.2)),
        ],
      ),
    );
  }

  // ── Standard row ───────────────────────────────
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
          Text('Loading sleep records...',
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
  final String sleep_date;

  final String sleep_duration;
  final String bedtime;
  final String wakeup_time;

  Joke(this.id, this.sleep_date, this.sleep_duration, this.bedtime,
      this.wakeup_time);
}