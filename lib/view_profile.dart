// import 'dart:convert';
// import 'package:url_launcher/url_launcher.dart';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
//
// import 'edit_profile.dart';
// class view_profile extends StatefulWidget {
//   const view_profile({super.key});
//
//   @override
//   State<view_profile> createState() => _view_profileState();
// }
//
// class _view_profileState extends State<view_profile> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//   Joke? _currentProfile;
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/user_view_profile"),
//         body: {"uid":prefs.getString('uid').toString()}
//     );
//
//     var jsonData = json.decode(data.body);
//
//     List<Joke> jokes = [];
//     for (var joke in jsonData["message"]) {
//       print(joke);
//       Joke newJoke = Joke(
//           joke["id"].toString(),
//           joke["name"],
//           joke["email"].toString(),
//           joke["phone"].toString(),
//           joke["place"].toString(),
//           joke["post"].toString(),
//         joke["pin"].toString(),
//         joke["lat"].toString(),
//         joke["long"].toString(),
//         joke["photo"].toString(),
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
//       appBar: AppBar(title: Text("Profile"),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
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
//                     item.pin.toString().toLowerCase().contains(searchText) ||
//                     item.post.toString().toLowerCase().contains(searchText) ||
//                     item.lat.toString().toLowerCase().contains(searchText) ||
//                     item.long.toString().toLowerCase().contains(searchText) ||
//                     item.photo.toString().toLowerCase().contains(searchText);
//
//                   }).toList();
//                   // Save the user's profile so the FAB can pass it to edit_profile
//                   if (snapshot.data.isNotEmpty) {
//                     _currentProfile = snapshot.data[0];
//                   }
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
//                                   await launchUrl(uri, mode: LaunchMode.externalApplication);
//                                   } else {
// // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
//                                   throw '❌ Could not launch $ipfsUrl';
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
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.add),
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(
//               builder: (context)=>edit_profile(profile: _currentProfile!
//               )));
//         },
//
//       ),
//       // floatingActionButton: FloatingActionButton(
//       //   child: const Icon(Icons.edit),   // ← was Icons.add
//       //   onPressed: () async {
//       //     if (_currentProfile == null) return;
//       //     // Wait for edit_profile to finish, then refresh this page
//       //     await Navigator.push(context, MaterialPageRoute(
//       //       builder: (context) => edit_profile(profile: _currentProfile!),
//       //     ));
//       //     if (mounted) setState(() {});   // triggers FutureBuilder to reload
//       //   },
//       // ),
//     );
//   }
//
//
//
//
//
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
//
//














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

  Joke? _currentProfile;
  String? _profilePhotoUrl;
  late Future<List<Joke>> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = _getJokes();
  }

  // ── Fetch profile ─────────────────────────────────
  Future<List<Joke>> _getJokes() async {
    final prefs = await SharedPreferences.getInstance();
    final ip    = prefs.getString('ip').toString();
    final uid   = prefs.getString('uid').toString();

    final response = await http.post(
      Uri.parse('$ip/user_view_profile'),
      body: {'uid': uid},
    );
    if (response.statusCode != 200) {
      throw Exception('Server error ${response.statusCode}');
    }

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

    if (list.isNotEmpty) {
      _currentProfile   = list.first;
      _profilePhotoUrl  = _resolvePhotoUrl(ip, list.first.photo);
    }
    return list;
  }

  String _resolvePhotoUrl(String ip, String photo) {
    if (photo.isEmpty || photo == 'null' || photo == 'None') return '';
    if (photo.startsWith('http')) return photo;
    final base = ip.endsWith('/myapp') ? ip.substring(0, ip.length - 6) : ip;
    if (!photo.startsWith('/')) photo = '/$photo';
    return '$base$photo';
  }

  Future<void> _refresh() async {
    setState(() {
      _profileFuture = _getJokes();
    });
    await _profileFuture;
  }

  Future<void> _openEdit() async {
    if (_currentProfile == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => edit_profile(profile: _currentProfile!),
      ),
    );
    if (mounted) {
      setState(() {
        _profileFuture = _getJokes();
      });
    }
  }

  Future<void> _openMaps() async {
    final p = _currentProfile;
    if (p == null) return;
    if (p.lat.isEmpty || p.long.isEmpty) {
      _snack('Location not available', _amber);
      return;
    }
    final uri = Uri.parse('https://www.google.com/maps/?q=${p.lat},${p.long}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _snack('Could not open map', _rose);
    }
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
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
              Expanded(
                child: RefreshIndicator(
                  color: _cyan,
                  backgroundColor: _surface,
                  onRefresh: _refresh,
                  child: FutureBuilder<List<Joke>>(
                    future: _profileFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return _buildLoading();
                      }
                      if (snapshot.hasError ||
                          !snapshot.hasData ||
                          snapshot.data!.isEmpty) {
                        return _buildError();
                      }
                      return _buildContent(snapshot.data!.first);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFab(),
    );
  }

  // ── Top bar ───────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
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
                Text('My Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                    )),
                SizedBox(height: 2),
                Text('View & edit your details',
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
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  // ── Loading ───────────────────────────────────────
  Widget _buildLoading() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .28),
        Center(
          child: Column(
            children: [
              SizedBox(
                width: 42, height: 42,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation(_cyan.withOpacity(.9)),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Loading profile...',
                  style: TextStyle(color: _textSub, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  // ── Error ─────────────────────────────────────────
  Widget _buildError() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(.1)),
          ),
          child: Column(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: _rose.withOpacity(.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.error_outline_rounded,
                    color: _rose, size: 28),
              ),
              const SizedBox(height: 16),
              const Text('Could not load profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  )),
              const SizedBox(height: 6),
              const Text('Check your connection and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _textSub, fontSize: 13)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _violet,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Main content ──────────────────────────────────
  Widget _buildContent(Joke p) {
    return ListView(
      physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      children: [
        _buildHeroCard(p),
        const SizedBox(height: 24),
        _sectionTitle('Account Details', 'Your personal information'),
        const SizedBox(height: 12),
        _infoTile(Icons.person_rounded,          'Name',  p.name),
        const SizedBox(height: 10),
        _infoTile(Icons.email_rounded,           'Email', p.email),
        const SizedBox(height: 10),
        _infoTile(Icons.phone_rounded,           'Phone', p.phone),
        const SizedBox(height: 10),
        _infoTile(Icons.location_city_rounded,   'Place', p.place),
        const SizedBox(height: 10),
        _infoTile(Icons.local_post_office_rounded,'Post',  p.post),
        const SizedBox(height: 10),
        _infoTile(Icons.pin_drop_rounded,        'Pin',   p.pin),
        const SizedBox(height: 24),
        _sectionTitle('Location', 'See it on Google Maps'),
        const SizedBox(height: 12),
        _buildLocationButton(),
      ],
    );
  }

  // ── Hero card (avatar + name + status chip) ───────
  Widget _buildHeroCard(Joke p) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _violet.withOpacity(.4),
              _bgMid,
              _cyan.withOpacity(.15),
            ],
          ),
          border: Border.all(color: Colors.white.withOpacity(.1)),
        ),
        child: Row(
          children: [
            Container(
              width: 76, height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _cyan.withOpacity(.8), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: _violet.withOpacity(.5),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipOval(child: _buildAvatarImage(size: 76)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.3,
                      )),
                  const SizedBox(height: 4),
                  Text(p.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _textSub,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      )),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _mint.withOpacity(.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _mint.withOpacity(.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6, height: 6,
                          decoration: const BoxDecoration(
                              color: _mint, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        const Text('Active Profile',
                            style: TextStyle(
                              color: _mint,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarImage({double size = 76}) {
    final url = _profilePhotoUrl ?? '';
    final fallback = Container(
      width: size, height: size,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [_violet, _cyan]),
      ),
      child: Icon(Icons.person_rounded,
          color: Colors.white, size: size * .5),
    );
    if (url.isEmpty) return fallback;
    return Image.network(
      url,
      width: size, height: size, fit: BoxFit.cover,
      loadingBuilder: (_, c, progress) => progress == null
          ? c
          : Container(width: size, height: size, color: _surface),
      errorBuilder: (_, __, ___) => fallback,
    );
  }

  // ── Info tile ─────────────────────────────────────
  Widget _infoTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(.09)),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_violet, _cyan],
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: _violet.withOpacity(.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white.withOpacity(.5),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    )),
                const SizedBox(height: 3),
                Text(value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Location button ───────────────────────────────
  Widget _buildLocationButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _openMaps,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _cyan.withOpacity(.22),
                _violet.withOpacity(.18),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _cyan.withOpacity(.4)),
          ),
          child: Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_cyan, _violet]),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: _cyan.withOpacity(.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(Icons.location_on_rounded,
                    color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Track My Location',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        )),
                    SizedBox(height: 3),
                    Text('Open in Google Maps',
                        style: TextStyle(
                          color: _textSub,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                        )),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: _cyan, size: 14),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -.2,
            )),
        const SizedBox(height: 3),
        Text(subtitle,
            style: const TextStyle(
              color: _textSub,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            )),
      ],
    );
  }

  // ── Gradient FAB ──────────────────────────────────
  Widget _buildFab() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_violet, _cyan]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _violet.withOpacity(.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _openEdit,
          borderRadius: BorderRadius.circular(16),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text('Edit Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ),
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

  Joke(this.id, this.name, this.email, this.phone, this.place, this.post,
      this.pin, this.lat, this.long, this.photo);
}