// import 'dart:math';
// import 'dart:convert';
// import 'package:url_launcher/url_launcher.dart';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class edit_profile extends StatefulWidget {
//   const edit_profile({super.key});
//
//   @override
//   State<edit_profile> createState() => _edit_profileState();
// }
//
// class _edit_profileState extends State<edit_profile> {
//
//   final name=TextEditingController();
//   final email=TextEditingController();
//   final phone=TextEditingController();
//   final place=TextEditingController();
//   final post=TextEditingController();
//   final pin=TextEditingController();
//   final lat=TextEditingController();
//   final long=TextEditingController();
//   final photo=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit Profile'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//         TextField(controller: name,
//         decoration: InputDecoration(
//           hintText: "Name",
//           border: OutlineInputBorder(),
//         ),
//         ),
//         TextField(controller: email,
//           decoration: InputDecoration(
//             hintText: "email",
//             border: OutlineInputBorder(),
//           ),
//         ),
//         TextField(controller: phone,
//           decoration: InputDecoration(
//             hintText: "phone",
//             border: OutlineInputBorder(),
//           ),
//         ),
//         TextField(controller: place,
//           decoration: InputDecoration(
//             hintText: "place",
//             border: OutlineInputBorder(),
//           ),
//         ),
//         TextField(controller: post,
//           decoration: InputDecoration(
//             hintText: "post",
//             border: OutlineInputBorder(),
//           ),
//         ),
//         TextField(controller: pin,
//           decoration: InputDecoration(
//             hintText: "pin",
//             border: OutlineInputBorder(),
//           ),
//         ),
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//
//
// // 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
//           final String ipfsUrl = "https://www.google.com/maps/?q=${i.lat.toString()},${i.long.toString()}";
//
// // ✅ Convert the string to a Uri object (required by url_launcher)
//           final Uri uri = Uri.parse(ipfsUrl);
//
// // 🔍 Check if the URL can be launched
//           if (await canLaunchUrl(uri)) {
// // 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
//           await launchUrl(uri, mode: LaunchMode.externalApplication);
//           } else {
// // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
//           throw '❌ Could not launch $ipfsUrl';
//           }
//         }, child: Text("Location"))
//
//       ],),),
//
//
//
//     );
//   }
// }















import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:sleepsense/userhome.dart';
import 'package:sleepsense/view_profile.dart';   // for the Joke class

class edit_profile extends StatefulWidget {
  final Joke? profile;                            // ← NEW: receive data
  const edit_profile({super.key, this.profile});

  @override
  State<edit_profile> createState() => _edit_profileState();
}

class _edit_profileState extends State<edit_profile> {

  final name  = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final place = TextEditingController();
  final post  = TextEditingController();
  final pin   = TextEditingController();
  final lat   = TextEditingController();
  final long  = TextEditingController();
  final photo = TextEditingController();

  bool _isSaving = false;

  // ✅ THE IMPORTANT PART — copy current data into the text fields
  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    if (p != null) {
      name.text  = p.name;
      email.text = p.email;
      phone.text = p.phone;
      place.text = p.place;
      post.text  = p.post;
      pin.text   = p.pin;
      lat.text   = p.lat;
      long.text  = p.long;
      photo.text = p.photo;
    }
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    place.dispose();
    post.dispose();
    pin.dispose();
    lat.dispose();
    long.dispose();
    photo.dispose();
    super.dispose();
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: color),
    );
  }

  // ✅ SAVE — POST changes to backend
  Future<void> _save() async {
    if (name.text.trim().isEmpty || email.text.trim().isEmpty) {
      _snack("Name and Email cannot be empty", Colors.orange);
      return;
    }

    setState(() => _isSaving = true);
    try {
      final sh  = await SharedPreferences.getInstance();
      final ip  = sh.getString('ip').toString();
      final uid = sh.getString('uid').toString();

      final data = await http.post(
        Uri.parse('$ip/edit_profile_post'),
        body: {
          'uid':   uid,
          'name':  name.text,
          'email': email.text,
          'phone': phone.text,
          'place': place.text,
          'post':  post.text,
          'pin':   pin.text,
        },
      );

      final decoded = jsonDecode(data.body);
      if (decoded['status'] == 'ok') {
        _snack("Profile updated successfully", Colors.green);
        Navigator.pop(context);           // go back to view_profile
      } else {
        _snack("Update failed. Please try again.", Colors.red);
      }
    } catch (e) {
      _snack("Connection error: $e", Colors.red);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  // ✅ View location on Google Maps
  Future<void> _openLocation() async {
    if (lat.text.isEmpty || long.text.isEmpty) {
      _snack("Location not available", Colors.orange);
      return;
    }
    final url  = "https://www.google.com/maps/?q=${lat.text},${long.text}";
    final uri  = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _snack("Could not open map", Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: place,
              decoration: const InputDecoration(
                labelText: "Place",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: post,
              decoration: const InputDecoration(
                labelText: "Post",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_post_office),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pin,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Pin",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.pin_drop),
              ),
            ),
            const SizedBox(height: 24),

            // Save button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: _isSaving
                    ? const SizedBox(
                  height: 20, width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white,
                  ),
                )
                    : const Text("Save Changes",
                    style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 12),

            // Location button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: _openLocation,
                icon: const Icon(Icons.location_on),
                label: const Text("View Location"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}