// import 'dart:convert';
// import 'dart:convert';
// import 'package:url_launcher/url_launcher.dart';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class view_mentors extends StatefulWidget {
//   const view_mentors({super.key});
//
//   @override
//   State<view_mentors> createState() => _view_mentorsState();
// }
//
// class _view_mentorsState extends State<view_mentors> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/users_view_mentors"),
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
//         joke["name"],
//         joke["email"].toString(),
//         joke["phone"].toString(),
//         joke["place"].toString(),
//         joke["post"].toString(),
//         joke["pin"].toString(),
//         joke["lat"].toString(),
//         joke["long"].toString(),
//         joke["photo"].toString(),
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
//       appBar: AppBar(title: Text('view Mentors'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//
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
//                     return item.name.toString().toLowerCase().contains(searchText) ||
//                         item.email.toString().toLowerCase().contains(searchText) ||
//                         item.phone.toString().toLowerCase().contains(searchText) ||
//                         item.place.toString().toLowerCase().contains(searchText)||
//                         item.pin.toString().toLowerCase().contains(searchText) ||
//                         item.post.toString().toLowerCase().contains(searchText) ||
//                         item.lat.toString().toLowerCase().contains(searchText) ||
//                         item.long.toString().toLowerCase().contains(searchText) ||
//                         item.photo.toString().toLowerCase().contains(searchText);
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
//                                   "Name:",
//                                   i.name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Email:",
//                                   i.email.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Phone:",
//                                   i.phone.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Place:",
//                                   i.place.toString(),
//                                 ),
//                                 _buildRow(
//                                   "Post:",
//                                   i.post.toString(),
//                                 ), _buildRow(
//                                   "Pin:",
//                                   i.pin.toString(),
//                                 ),
//                                 ElevatedButton(onPressed: () async{
//                                   SharedPreferences sh=await SharedPreferences.getInstance();
//
// // 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
//                                   final String ipfsUrl = "https://www.google.com/maps/?q=${i.lat.toString()},${i.long.toString()}";
//
// // ✅ Convert the string to a Uri object (required by url_launcher)
//                                   final Uri uri = Uri.parse(ipfsUrl);
//
// // 🔍 Check if the URL can be launched
//                                   if (await canLaunchUrl(uri)) {
// // 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
//                                     await launchUrl(uri, mode: LaunchMode.externalApplication);
//                                   } else {
// // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
//                                     throw '❌ Could not launch $ipfsUrl';
//                                   }
//                                 }, child: Text("Track Location")),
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
//   final String name;
//
//   final String email;
//   final String phone;
//   final String place;
//   final String post;
//   final String pin;
//   final String lat;
//   final String long;
//   final String photo;
//
//
//
//
//
//
//   Joke(this.id,this.name,this.email,this.phone,this.place,this.post,this.pin,this.lat,this.long,this.photo);
// //  print("hiiiii");
// }
















import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:sleepsense/userhome.dart';

class view_mentors extends StatefulWidget {
  const view_mentors({super.key});

  @override
  State<view_mentors> createState() => _view_mentorsState();
}

class _view_mentorsState extends State<view_mentors> {

  // ── Brand palette (same as userhome.dart) ──────────
  static const Color _bgDark  = Color(0xFF080d24);
  static const Color _bgMid   = Color(0xFF121838);
  static const Color _bgEnd   = Color(0xFF1a1540);
  static const Color _violet  = Color(0xFF7c5cff);
  static const Color _cyan    = Color(0xFF22d3ee);
  static const Color _mint    = Color(0xFF34d399);
  static const Color _amber   = Color(0xFFffb020);
  static const Color _rose    = Color(0xFFff5c7a);
  static const Color _surface = Color(0xFF151a3d);
  static const Color _textSub = Color(0x99FFFFFF);

  final TextEditingController searchController = TextEditingController();
  String searchText = '';
  late Future<List<Joke>> _future;
  String _ip = '';

  @override
  void initState() {
    super.initState();
    _future = _getJokes();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ══════════════════════════════════════════════
  // 🌐 FETCH MENTORS (cached future — no re-request on search)
  // ══════════════════════════════════════════════
  Future<List<Joke>> _getJokes() async {
    final prefs = await SharedPreferences.getInstance();
    _ip = prefs.getString('ip').toString();
    final uid = prefs.getString('uid').toString();

    final response = await http.post(
      Uri.parse('$_ip/users_view_mentors'),
      body: {'uid': uid},
    );

    final jsonData = json.decode(response.body);
    final List<Joke> list = [];
    for (var j in jsonData['message']) {
      list.add(Joke(
        j['id'].toString(),
        j['name'].toString(),
        j['email'].toString(),
        j['phone'].toString(),
        j['place'].toString(),
        j['post'].toString(),
        j['pin'].toString(),
        j['lat'].toString(),
        j['long'].toString(),
        j['photo'].toString(),
      ));
    }
    return list;
  }

  Future<void> _refresh() async {
    setState(() => _future = _getJokes());
    await _future;
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const userhome()),
      );
    }
  }

  String _photoUrl(String photo) {
    if (photo.isEmpty || photo == 'null' || photo == 'None') return '';
    if (photo.startsWith('http')) return photo;
    final base = _ip.endsWith('/myapp')
        ? _ip.substring(0, _ip.length - 6)
        : _ip;
    if (!photo.startsWith('/')) photo = '/$photo';
    return '$base$photo';
  }

  Future<void> _openMaps(String lat, String long) async {
    if (lat.isEmpty || long.isEmpty || lat == 'null' || long == 'null') {
      _snack('Location not available for this mentor', _amber);
      return;
    }
    final uri = Uri.parse('https://www.google.com/maps/?q=$lat,$long');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _snack('Could not open map', _rose);
    }
  }

  void _snack(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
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
          bottom: false,
          child: Column(
            children: [
              _buildTopBar(),
              _buildSearchField(),
              Expanded(
                child: RefreshIndicator(
                  color: _cyan,
                  backgroundColor: _surface,
                  onRefresh: _refresh,
                  child: FutureBuilder<List<Joke>>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return _buildLoading();
                      }
                      if (snapshot.hasError ||
                          !snapshot.hasData ||
                          snapshot.data!.isEmpty) {
                        return _buildEmpty();
                      }
                      final q = searchText.toLowerCase();
                      final filtered = snapshot.data!.where((m) {
                        return m.name.toLowerCase().contains(q) ||
                            m.email.toLowerCase().contains(q) ||
                            m.phone.toLowerCase().contains(q) ||
                            m.place.toLowerCase().contains(q) ||
                            m.post.toLowerCase().contains(q) ||
                            m.pin.toLowerCase().contains(q);
                      }).toList();
                      if (filtered.isEmpty) return _buildEmpty();
                      return ListView.builder(
                        physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        padding:
                        const EdgeInsets.fromLTRB(20, 4, 20, 30),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) =>
                            _buildMentorCard(filtered[i]),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Top bar ─────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: _goBack,
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Our Mentors',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                    )),
                SizedBox(height: 2),
                Text('Approved & verified professionals',
                    style: TextStyle(
                      color: _textSub,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_violet, _cyan]),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: _violet.withOpacity(.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.supervisor_account_rounded,
                color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  // ── Search bar ──────────────────────────────────
  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: TextField(
        controller: searchController,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        cursorColor: _cyan,
        onChanged: (v) => setState(() => searchText = v),
        decoration: InputDecoration(
          hintText: 'Search by name, place, phone...',
          hintStyle: TextStyle(
              color: Colors.white.withOpacity(.35), fontSize: 13.5),
          prefixIcon:
          const Icon(Icons.search_rounded, color: _cyan, size: 20),
          suffixIcon: searchText.isNotEmpty
              ? IconButton(
            onPressed: () {
              searchController.clear();
              setState(() => searchText = '');
            },
            icon: Icon(Icons.close_rounded,
                color: Colors.white.withOpacity(.5), size: 18),
          )
              : null,
          filled: true,
          fillColor: Colors.white.withOpacity(.05),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.white.withOpacity(.1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.white.withOpacity(.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _cyan, width: 1.5),
          ),
        ),
      ),
    );
  }

  // ── Mentor card ─────────────────────────────────
  Widget _buildMentorCard(Joke m) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(.09)),
      ),
      child: Column(
        children: [
          // Header: avatar + name/email + verified chip
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _avatar(m.photo, size: 54),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.2,
                          )),
                      const SizedBox(height: 3),
                      Text(m.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _textSub,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          )),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: _mint.withOpacity(.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _mint.withOpacity(.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                            color: _mint, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 5),
                      const Text('Verified',
                          style: TextStyle(
                            color: _mint,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            color: Colors.white.withOpacity(.08),
          ),

          // Info grid (2×2)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _infoChip(
                          Icons.phone_rounded, 'Phone', m.phone),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _infoChip(Icons.location_city_rounded,
                          'Place', m.place),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _infoChip(Icons.local_post_office_rounded,
                          'Post', m.post),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _infoChip(
                          Icons.pin_drop_rounded, 'Pin', m.pin),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Track Location gradient button
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openMaps(m.lat, m.long),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _violet.withOpacity(.85),
                        _cyan.withOpacity(.85),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: _violet.withOpacity(.35),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on_rounded,
                            color: Colors.white, size: 18),
                        SizedBox(width: 8),
                        Text('Track Location',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: .2,
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.04),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(.07)),
      ),
      child: Row(
        children: [
          Icon(icon, color: _cyan.withOpacity(.8), size: 15),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white.withOpacity(.4),
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    )),
                const SizedBox(height: 2),
                Text(value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Avatar (network photo or gradient fallback) ─
  Widget _avatar(String photo, {double size = 54}) {
    final url = _photoUrl(photo);
    final fallback = Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [_violet, _cyan]),
      ),
      child: Icon(Icons.person_rounded,
          color: Colors.white, size: size * .5),
    );
    Widget child;
    if (url.isEmpty) {
      child = fallback;
    } else {
      child = Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (_, c, progress) => progress == null
            ? c
            : Container(width: size, height: size, color: _surface),
        errorBuilder: (_, __, ___) => fallback,
      );
    }
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _cyan.withOpacity(.6), width: 2),
      ),
      child: ClipOval(child: child),
    );
  }

  // ── Loading state ───────────────────────────────
  Widget _buildLoading() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .22),
        Center(
          child: Column(
            children: [
              SizedBox(
                width: 42,
                height: 42,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation(_cyan.withOpacity(.9)),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Loading mentors...',
                  style: TextStyle(color: _textSub, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  // ── Empty / error state ─────────────────────────
  Widget _buildEmpty() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .12),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(.1)),
          ),
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    _violet.withOpacity(.3),
                    _cyan.withOpacity(.2),
                  ]),
                  shape: BoxShape.circle,
                  border: Border.all(color: _violet.withOpacity(.35)),
                ),
                child: const Icon(Icons.supervisor_account_rounded,
                    color: _cyan, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                searchText.isEmpty
                    ? 'No mentors available'
                    : 'No mentors match your search',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                searchText.isEmpty
                    ? 'Check back later — approved mentors will show up here.'
                    : 'Try a different name, place or phone number.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(.5),
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Refresh'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _cyan,
                  side: BorderSide(color: _cyan.withOpacity(.5)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      ],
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

  Joke(this.id, this.name, this.email, this.phone, this.place, this.post,
      this.pin, this.lat, this.long, this.photo);
}