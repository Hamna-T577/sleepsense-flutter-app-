// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class view_suggestions extends StatefulWidget {
//   const view_suggestions({super.key});
//
//   @override
//   State<view_suggestions> createState() => _view_replyState();
// }
//
// class _view_replyState extends State<view_suggestions> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_suggestions"),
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
//         joke["suggestions"].toString(),
//         joke["date"].toString(),
//         joke["mentor_name"].toString(),
//         joke["mentor_email"].toString(),
//
//
//
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('View Suggestions'),leading: IconButton(onPressed: (){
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
//                     return item.suggestions.toString().toLowerCase().contains(searchText) ||
//                         item.date.toString().toLowerCase().contains(searchText) ||
//                         item.mentor_name.toString().toLowerCase().contains(searchText) ||
//                         item.mentor_email.toString().toLowerCase().contains(searchText);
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
//                                   "Mentor name:",
//                                   i.mentor_name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "mentor_email:",
//                                   i.mentor_email.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "suggestions:",
//                                   i.suggestions.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "date:",
//                                   i.date.toString(),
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
//   final String suggestions;
//
//   final String date;
//   final String mentor_name;
//   final String mentor_email;
//
//
//   Joke(this.id, this.suggestions, this.date, this.mentor_name,this.mentor_email,
//       );
// //  print("hiiiii");
// }















import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';

class view_suggestions extends StatefulWidget {
  const view_suggestions({super.key});

  @override
  State<view_suggestions> createState() => _view_replyState();
}

class _view_replyState extends State<view_suggestions> {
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
      Uri.parse(prefs.getString("ip").toString() + "/view_suggestions"),
      body: {"uid": prefs.getString('uid').toString()},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["suggestions"].toString(),
        joke["date"].toString(),
        joke["mentor_name"].toString(),
        joke["mentor_email"].toString(),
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
              _topBar('Suggestions', 'Personalised tips from your mentor'),
              _searchBar('Search suggestions, mentors, dates...'),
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
                        icon: Icons.lightbulb_outline_rounded,
                        title: 'No suggestions yet',
                        subtitle:
                        'Your mentor\'s tips will appear here once sent.',
                      );
                    }

                    var filteredData = snapshot.data!.where((item) {
                      return item.suggestions.toString().toLowerCase().contains(searchText) ||
                          item.date.toString().toLowerCase().contains(searchText) ||
                          item.mentor_name.toString().toLowerCase().contains(searchText) ||
                          item.mentor_email.toString().toLowerCase().contains(searchText);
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
                        return _buildSuggestionCard(filteredData[index]);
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

  // ── Suggestion card ────────────────────────────
  Widget _buildSuggestionCard(Joke i) {
    final initial = i.mentor_name.isNotEmpty
        ? i.mentor_name.trim()[0].toUpperCase()
        : '?';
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
          // Mentor header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_violet, _cyan],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _violet.withOpacity(.45),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(initial,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i.mentor_name.isEmpty ? 'Mentor' : i.mentor_name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.verified_rounded,
                            color: _mint, size: 12),
                        const SizedBox(width: 4),
                        Text('Verified Mentor',
                            style: TextStyle(
                                color: _mint,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: _cyan.withOpacity(.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _cyan.withOpacity(.35)),
                ),
                child: Text(i.date,
                    style: const TextStyle(
                        color: _cyan,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Suggestion highlight box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _violet.withOpacity(.15),
                  _cyan.withOpacity(.08),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _violet.withOpacity(.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.lightbulb_rounded,
                        color: _amber, size: 14),
                    const SizedBox(width: 6),
                    Text('SUGGESTION',
                        style: TextStyle(
                            color: _amber,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  i.suggestions.isEmpty ? '—' : i.suggestions,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.55,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          _buildRow("Email", i.mentor_email),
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
            width: 60,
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
          Text('Loading suggestions...',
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
  final String suggestions;

  final String date;
  final String mentor_name;
  final String mentor_email;

  Joke(this.id, this.suggestions, this.date, this.mentor_name,
      this.mentor_email);
}