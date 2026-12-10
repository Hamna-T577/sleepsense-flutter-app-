// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class view_reply extends StatefulWidget {
//   const view_reply({super.key});
//
//   @override
//   State<view_reply> createState() => _view_replyState();
// }
//
// class _view_replyState extends State<view_reply> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_reply"),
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
//         joke["complaint"].toString(),
//         joke["complaint_date"].toString(),
//         joke["reply"].toString(),
//         joke["reply_date"].toString(),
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
//       appBar: AppBar(title: Text('View Reply'),leading: IconButton(onPressed: (){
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
//                     return item.complaint.toString().toLowerCase().contains(searchText) ||
//                         item.complaint_date.toString().toLowerCase().contains(searchText) ||
//                         item.reply.toString().toLowerCase().contains(searchText) ||
//                         item.reply_date.toString().toLowerCase().contains(searchText);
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
//                                   "Complaint:",
//                                   i.complaint.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "complaint_date:",
//                                   i.complaint_date.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "reply:",
//                                   i.reply.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "reply_date:",
//                                   i.reply_date.toString(),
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
//   final String complaint;
//
//   final String complaint_date;
//   final String reply;
//   final String reply_date;
//
//
//   Joke(this.id, this.complaint, this.complaint_date, this.reply,this.reply_date,
//       );
// //  print("hiiiii");
// }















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

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _mint = Color(0xFF34d399);
  static const Color _rose = Color(0xFFff5c7a);
  static const Color _amber = Color(0xFFffb020);

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String b = prefs.getString("lid").toString();
    String foodimage = "";
    var data = await http.post(
      Uri.parse(prefs.getString("ip").toString() + "/view_reply"),
      body: {"uid": prefs.getString('uid').toString()},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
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
              _topBar('View Reply', 'Complaint & mentor responses'),
              _searchBar('Search complaints, replies, dates...'),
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
                        icon: Icons.forum_outlined,
                        title: 'No replies yet',
                        subtitle: 'Your mentor replies will appear here.',
                      );
                    }

                    var filteredData = snapshot.data!.where((item) {
                      return item.complaint.toString().toLowerCase().contains(searchText) ||
                          item.complaint_date.toString().toLowerCase().contains(searchText) ||
                          item.reply.toString().toLowerCase().contains(searchText) ||
                          item.reply_date.toString().toLowerCase().contains(searchText);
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
                        return _buildReplyCard(filteredData[index]);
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

  // ── Reply card ──────────────────────────────────
  Widget _buildReplyCard(Joke i) {
    final hasReply = i.reply.isNotEmpty && i.reply != 'None';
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
          // Header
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
                child: const Icon(Icons.confirmation_num_outlined,
                    color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ticket #${i.id}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 1),
                    Text('Complaint & Reply',
                        style: TextStyle(
                            color: Colors.white.withOpacity(.5),
                            fontSize: 11,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: (hasReply ? _mint : _amber).withOpacity(.15),
                  borderRadius: BorderRadius.circular(20),
                  border:
                  Border.all(color: (hasReply ? _mint : _amber).withOpacity(.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                            color: hasReply ? _mint : _amber,
                            shape: BoxShape.circle)),
                    const SizedBox(width: 5),
                    Text(hasReply ? 'Replied' : 'Pending',
                        style: TextStyle(
                            color: hasReply ? _mint : _amber,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Complaint section
          _sectionLabel('Complaint', Icons.chat_bubble_outline_rounded, _violet),
          const SizedBox(height: 8),
          Text(
            i.complaint.isEmpty ? '—' : i.complaint,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          _buildRow("Sent", i.complaint_date),

          const SizedBox(height: 14),
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Colors.white.withOpacity(.1),
                Colors.white.withOpacity(.02),
              ]),
            ),
          ),
          const SizedBox(height: 14),

          // Reply section
          _sectionLabel('Mentor Reply', Icons.forum_outlined, _mint),
          const SizedBox(height: 8),
          Text(
            hasReply ? i.reply : 'Awaiting mentor reply...',
            style: TextStyle(
              color: hasReply ? Colors.white : Colors.white.withOpacity(.4),
              fontSize: 14.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
              fontStyle: hasReply ? FontStyle.normal : FontStyle.italic,
            ),
          ),
          if (hasReply) ...[
            const SizedBox(height: 8),
            _buildRow("Replied", i.reply_date),
          ],
        ],
      ),
    );
  }

  // ── Section label ──────────────────────────────
  Widget _sectionLabel(String label, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 6),
        Text(label.toUpperCase(),
            style: TextStyle(
                color: color,
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4)),
      ],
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

  // ── Loading ─────────────────────────────────────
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
          Text('Loading replies...',
              style: TextStyle(
                  color: Colors.white.withOpacity(.6),
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ── Empty / error ───────────────────────────────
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
  final String complaint;

  final String complaint_date;
  final String reply;
  final String reply_date;

  Joke(this.id, this.complaint, this.complaint_date, this.reply, this.reply_date);
}