// import 'dart:convert';
// import 'dart:math';
// import 'package:flutter/foundation.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import "package:file_picker/file_picker.dart";
// import 'package:flutter/foundation.dart'; // kIsWeb
// import 'dart:typed_data';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
//
//
// import 'login.dart';
// class register extends StatefulWidget {
//   const register({super.key});
//
//   @override
//   State<register> createState() => _registerState();
// }
//
// class _registerState extends State<register> {
//   final name=TextEditingController();
//   final email=TextEditingController();
//   final place=TextEditingController();
//   final pin=TextEditingController();
//   final post=TextEditingController();
//   final phone=TextEditingController();
//
//   final lat=TextEditingController();
//   final long=TextEditingController();
//   final photo=TextEditingController();
//   final password=TextEditingController();
//   final confirmPassword=TextEditingController();
//
//
//   // =====================================================
//   // 📸 FILE UPLOAD VARIABLES
//   // =====================================================
//   PlatformFile? _selectedFile;
//   Uint8List? _webFileBytes;
//   String? _result;
//   bool _isLoading = false;
//
//
//
//   // =====================================================
//   // 📸 PICK FILE FUNCTION
//   // =====================================================
//   Future<void> _pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       allowMultiple: false,
//       type: FileType.any, // Any file type allowed
//     );
//
//     if (result != null) {
//       setState(() {
//         _selectedFile = result.files.first;
//         _result = null;
//       });
//
//       if (kIsWeb) {
//         _webFileBytes = result.files.first.bytes;
//       }
//     }
//   }
//   // =====================================================
//   // 📸 END FILE PICK SECTION
//   // =====================================================
//
//
//
//
//
//
//   String? selectedAreaId;
//   List<Map<String, String>> areaList = [];
//
//   // 📍📍📍 LOCATION VARIABLES START 📍📍📍
//   LatLng? selectedLocation;
//   final MapController _mapController = MapController();
//   bool _gettingLocation = false;
//   // 📍📍📍 LOCATION VARIABLES END 📍📍📍
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   // 📍📍📍 LOCATION LOGIC START 📍📍📍
//   Future<void> _useCurrentLocation() async {
//     setState(() => _gettingLocation = true);
//
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         _showSnack("Enable location services", Colors.orange);
//         setState(() => _gettingLocation = false);
//         return;
//       }
//
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//       }
//
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         _showSnack("Location permission denied", Colors.red);
//         setState(() => _gettingLocation = false);
//         return;
//       }
//
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//
//       LatLng current =
//       LatLng(position.latitude, position.longitude);
//       setState(() {
//         selectedLocation = current;
//         _gettingLocation = false;
//       });
//
//       _mapController.move(current, 15);
//       _showSnack("Location captured successfully", Colors.green);
//     } catch (e) {
//       _showSnack("Error getting location", Colors.red);
//       setState(() => _gettingLocation = false);
//     }
//   }
//   // 📍📍📍 LOCATION LOGIC END 📍📍📍
//
//   void _showSnack(String msg, Color color) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(title: Text('Registration'),),
//         body:
//         SingleChildScrollView(child:  Center(child: Column(children: [
//           TextField(controller: name,
//             decoration: InputDecoration(
//                 hintText: 'Enter name',
//                 border: OutlineInputBorder()
//             ),),
//           TextField(controller: email,
//             decoration: InputDecoration(
//                 hintText: 'Enter email',
//                 border: OutlineInputBorder()
//             ),), TextField(controller: phone,
//             decoration: InputDecoration(
//                 hintText: 'Enter phone',
//                 border: OutlineInputBorder()
//             ),), TextField(controller: place,
//             decoration: InputDecoration(
//                 hintText: 'Enter place',
//                 border: OutlineInputBorder()
//             ),), TextField(controller: pin,
//             decoration: InputDecoration(
//                 hintText: 'Enter pin',
//                 border: OutlineInputBorder()
//             ),), TextField(controller: post,
//             decoration: InputDecoration(
//                 hintText: 'Enter post',
//                 border: OutlineInputBorder()
//             ),), TextField(controller: password,
//             decoration: InputDecoration(
//                 hintText: 'Enter password',
//                 border: OutlineInputBorder()
//             ),),
//           TextField(controller: confirmPassword,
//             decoration: InputDecoration(
//                 hintText: 'Enter confirm Password',
//                 border: OutlineInputBorder()
//             ),),
//           // =====================================================
//           // 📸 FILE SELECTOR BUTTON + PREVIEW
//           // =====================================================
//           ElevatedButton.icon(
//             icon: Icon(Icons.upload_file),
//             label: Text("Select File"),
//             onPressed: _pickFile,
//           ),
//           if (_selectedFile != null) ...[
//             SizedBox(height: 10),
//             Text("Selected: ${_selectedFile!.name}"),
//           ],
//           // =====================================================
//           // 📸 END FILE SELECTOR
//           // =====================================================
//
//
//
//
//           // 🗺️🗺️🗺️ MAP LOCATION UI START 🗺️🗺️🗺️
//           SizedBox(
//             height: 250,
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: selectedLocation ??
//                     LatLng(11.2588, 75.7804),
//                 initialZoom: 12,
//                 onTap: (_, point) {
//                   setState(() => selectedLocation = point);
//                   _mapController.move(point, 15);
//                 },
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                   'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//                   subdomains: const ['a', 'b', 'c'],
//                 ),
//                 if (selectedLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: selectedLocation!,
//                         child: const Icon(
//                           Icons.location_on,
//                           color: Colors.red,
//                           size: 40,
//                         ),
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//           // 🗺️🗺️🗺️ MAP LOCATION UI END 🗺️🗺️🗺️
//
//           const SizedBox(height: 12),
//           const SizedBox(height: 12),
//
//           // 📍📍📍 USE CURRENT LOCATION BUTTON START 📍📍📍
//           ElevatedButton.icon(
//             onPressed:
//             _gettingLocation ? null : _useCurrentLocation,
//             icon: _gettingLocation
//                 ? const SizedBox(
//               width: 16,
//               height: 16,
//               child: CircularProgressIndicator(
//                 strokeWidth: 2,
//                 color: Colors.white,
//               ),
//             )
//                 : const Icon(Icons.my_location),
//             label: Text(_gettingLocation
//                 ? "Getting Location..."
//                 : "Use Current Location"),
//           ),
//           // 📍📍📍 USE CURRENT LOCATION BUTTON END 📍📍📍
//
//
//
//
//           ElevatedButton(onPressed: () async{
//             SharedPreferences sh=await SharedPreferences.getInstance();
//             // var data = await http.post(Uri.parse('${sh.getString('ip')}/user_register'),
//             //     body:{
//             //       'name' : name.text,
//             //       'email' : email.text,
//             //       'password' : password.text,
//             //       'place' : place.text,
//             //       'post' : post.text,
//             //       'pin' : pin.text,
//             //       'phone' : phone.text,
//             //       'confirmPassword' : confirmPassword.text,
//             //       "latitude": selectedLocation!.latitude.toString(),
//             //       "longitude": selectedLocation!.longitude.toString(),
//             //
//             //     }
//             // );
//             // var decoded=jsonDecode(data.body);
//
//
//
//             // =====================================================
//             // 🌐 SERVER REQUEST (POST to Django)
//             // =====================================================
//             var request =   await http.MultipartRequest(
//                 'POST',
//                 Uri.parse('${sh.getString('ip')}/user_register')
//             );
//
//             // 🔹 Normal Form Data
//             request.fields['name'] = name.text;
//             request.fields['email'] = email.text;
//             request.fields['place'] = place.text;
//             request.fields['post'] = post.text;
//             request.fields['pin'] = pin.text;
//             request.fields['phone'] = phone.text;
//             request.fields['password'] = password.text;
//             request.fields['confirmPassword'] = confirmPassword.text;
//             request.fields['latitude'] = selectedLocation!.latitude.toString();
//             request.fields['longitude'] = selectedLocation!.longitude.toString();
//             request.fields['uid'] = sh.getString('uid').toString();
//
//
//
//             // 'name' : name.text,
//             //       'email' : email.text,
//             //       'password' : password.text,
//             //       'place' : place.text,
//             //       'post' : post.text,
//             //       'pin' : pin.text,
//             //       'phone' : phone.text,
//             //       'confirmPassword' : confirmPassword.text,
//             //       "latitude": selectedLocation!.latitude.toString(),
//             //       "longitude": selectedLocation!.longitude.toString(),
//             // 🔹 File Upload Part
//             if (kIsWeb) {
//               request.files.add(http.MultipartFile.fromBytes(
//                 'file',
//                 _webFileBytes!,
//                 filename: _selectedFile!.name,
//               ));
//             } else {
//               request.files.add(await http.MultipartFile.fromPath(
//                 'file',
//                 _selectedFile!.path!,
//               ));
//             }
//             // =====================================================
//             // 🌐 END SERVER UPLOAD SECTION
//             // =====================================================
//
//             // var response = await request.send();
//
//             var streamedResponse =await request.send();
//             var response = await http.Response.fromStream(streamedResponse);
//
//             var decodedata=jsonDecode(response.body);
//             if (decodedata['status']=='Successfully added'){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//             }
//             else if(decodedata['status']=='Password Mismatch'){
//               _showSnack("Password Mismatch",Colors.red);
//             }
//             else{
//               _showSnack("Enter Valid Data",Colors.red);
//             }
//           }, child: Text("Register")),
//
// ElevatedButton(onPressed: (){
//   Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
// }
//     , child: Text('Login'))
//         ],),),)
//
//     );
//   }
// }
// /* 📍📍📍 LOCATION PICKER SCREEN START 📍📍📍 */
// class LocationPicker extends StatefulWidget {
//   final LatLng initial;
//   const LocationPicker({Key? key, required this.initial}) : super(key: key);
//
//   @override
//   State<LocationPicker> createState() => _LocationPickerState();
// }
//
// class _LocationPickerState extends State<LocationPicker> {
//   late LatLng picked;
//   final MapController _mapController = MapController();
//
//   @override
//   void initState() {
//     super.initState();
//     picked = widget.initial;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Pick Location"),
//         backgroundColor: Colors.green,
//       ),
//       body: FlutterMap(
//         mapController: _mapController,
//         options: MapOptions(
//           initialCenter: picked,
//           initialZoom: 13,
//           onTap: (_, point) => setState(() => picked = point),
//         ),
//         children: [
//           TileLayer(
//             urlTemplate:
//             'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 point: picked,
//                 child: const Icon(Icons.location_on,
//                     color: Colors.red, size: 40),
//               ),
//             ],
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => Navigator.pop(context, picked),
//         child: const Icon(Icons.check),
//       ),
//     );
//   }
// }
// /* 📍📍📍 LOCATION PICKER SCREEN END 📍📍📍 */



























import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:file_picker/file_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'login.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  final name = TextEditingController();
  final email = TextEditingController();
  final place = TextEditingController();
  final pin = TextEditingController();
  final post = TextEditingController();
  final phone = TextEditingController();

  final lat = TextEditingController();
  final long = TextEditingController();
  final photo = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  // ── File upload variables ──────────────────────
  PlatformFile? _selectedFile;
  Uint8List? _webFileBytes;
  String? _result;
  bool _isLoading = false;

  // ── Location variables ─────────────────────────
  LatLng? selectedLocation;
  final MapController _mapController = MapController();
  bool _gettingLocation = false;

  // ── UI state ───────────────────────────────────
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isSubmitting = false;

  String? selectedAreaId;
  List<Map<String, String>> areaList = [];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // ── Palette ────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _mint = Color(0xFF34d399);
  static const Color _rose = Color(0xFFff5c7a);
  static const Color _amber = Color(0xFFffb020);
  static const Color _textSub = Color(0x99FFFFFF);

  // ══════════════════════════════════════════════
  // ✅ VALIDATORS (match Django backend rules)
  // ══════════════════════════════════════════════
  String? _validateName(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Name is required';
    if (!RegExp(r'^[a-zA-Z\s]{3,50}$').hasMatch(t)) {
      return 'Name must be 3-50 letters only';
    }
    return null;
  }

  String? _validateEmail(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Email is required';
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(t)) {
      return 'Enter a valid email (e.g. user@example.com)';
    }
    return null;
  }

  String? _validatePhone(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Phone number is required';
    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(t)) {
      return 'Enter a valid 10-digit Indian mobile number';
    }
    return null;
  }

  String? _validatePlace(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Place is required';
    if (!RegExp(r'^[a-zA-Z\s]{3,50}$').hasMatch(t)) {
      return 'Place must be 3-50 letters only';
    }
    return null;
  }

  String? _validatePost(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Post is required';
    if (!RegExp(r'^[a-zA-Z\s]{3,50}$').hasMatch(t)) {
      return 'Post must be 3-50 letters only';
    }
    return null;
  }

  String? _validatePin(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'PIN code is required';
    if (!RegExp(r'^\d{6}$').hasMatch(t)) {
      return 'Enter a valid 6-digit PIN code';
    }
    return null;
  }

  String? _validatePassword(String? v) {
    final t = v ?? '';
    if (t.isEmpty) return 'Password is required';
    if (t.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(t)) {
      return 'Must include at least 1 uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(t)) {
      return 'Must include at least 1 lowercase letter';
    }
    if (!RegExp(r'\d').hasMatch(t)) {
      return 'Must include at least 1 number';
    }
    return null;
  }

  String? _validateConfirmPassword(String? v) {
    final t = v ?? '';
    if (t.isEmpty) return 'Please confirm your password';
    if (t != password.text) return 'Passwords do not match';
    return null;
  }

  // ══════════════════════════════════════════════
  // 📸 PICK FILE FUNCTION
  // ══════════════════════════════════════════════
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (result != null) {
      setState(() {
        _selectedFile = result.files.first;
        _result = null;
      });

      if (kIsWeb) {
        _webFileBytes = result.files.first.bytes;
      }
    }
  }

  // ══════════════════════════════════════════════
  // 📍 CURRENT LOCATION LOGIC
  // ══════════════════════════════════════════════
  Future<void> _useCurrentLocation() async {
    setState(() => _gettingLocation = true);

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showSnack("Enable location services", _amber);
        setState(() => _gettingLocation = false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showSnack("Location permission denied", _rose);
        setState(() => _gettingLocation = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      LatLng current = LatLng(position.latitude, position.longitude);
      setState(() {
        selectedLocation = current;
        _gettingLocation = false;
      });

      _mapController.move(current, 15);
      _showSnack("Location captured successfully", _mint);
    } catch (e) {
      _showSnack("Error getting location", _rose);
      setState(() => _gettingLocation = false);
    }
  }

  void _showSnack(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  // ══════════════════════════════════════════════
  // 🎨 INPUT DECORATION HELPER
  // ══════════════════════════════════════════════
  InputDecoration _deco({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle:
      TextStyle(color: Colors.white.withOpacity(.35), fontSize: 14),
      prefixIcon: Icon(icon, color: _cyan.withOpacity(.85), size: 19),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white.withOpacity(.05),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(.1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _cyan, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _rose, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _rose, width: 1.5),
      ),
      errorStyle: const TextStyle(
          color: _rose, fontSize: 11.5, fontWeight: FontWeight.w500),
    );
  }

  // ══════════════════════════════════════════════
  // 🎨 SECTION CARD HELPER
  // ══════════════════════════════════════════════
  Widget _sectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _violet.withOpacity(.35),
                      _cyan.withOpacity(.25),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _violet.withOpacity(.35)),
                ),
                child: Icon(icon, color: _cyan, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(.45),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════
  // 🚀 SUBMIT
  // ══════════════════════════════════════════════
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      _showSnack("Please fix the highlighted fields", _amber);
      return;
    }
    if (selectedLocation == null) {
      _showSnack("Please pick your location on the map", _amber);
      return;
    }
    if (_selectedFile == null) {
      _showSnack("Please upload a proof document", _amber);
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${sh.getString('ip')}/user_register'),
      );

      request.fields['name'] = name.text;
      request.fields['email'] = email.text;
      request.fields['place'] = place.text;
      request.fields['post'] = post.text;
      request.fields['pin'] = pin.text;
      request.fields['phone'] = phone.text;
      request.fields['password'] = password.text;
      request.fields['confirmPassword'] = confirmPassword.text;
      request.fields['latitude'] = selectedLocation!.latitude.toString();
      request.fields['longitude'] = selectedLocation!.longitude.toString();
      request.fields['uid'] = sh.getString('uid').toString();

      if (kIsWeb) {
        request.files.add(http.MultipartFile.fromBytes(
          'file',
          _webFileBytes!,
          filename: _selectedFile!.name,
        ));
      } else {
        request.files.add(await http.MultipartFile.fromPath(
          'file',
          _selectedFile!.path!,
        ));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      var decodedata = jsonDecode(response.body);

      if (!mounted) return;

      if (decodedata['status'] == 'Successfully added') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => login()),
        );
      } else if (decodedata['status'] == 'Password Mismatch') {
        _showSnack("Password Mismatch", _rose);
      } else {
        _showSnack("Enter Valid Data", _rose);
      }
    } catch (e) {
      _showSnack("Connection error. Please check your server.", _rose);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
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
          child: Column(
            children: [
              // ── Top bar ────────────────────────
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white, size: 24),
                    ),
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ── Hero header ─────────
                        Center(
                          child: Container(
                            width: 72,
                            height: 72,
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [_violet, _cyan],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _violet.withOpacity(.5),
                                  blurRadius: 30,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.person_add_alt_1_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                        ),
                        const Text(
                          'Join SleepSense',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.6,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Create your account to start tracking sleep and fatigue',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.6),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 26),

                        // ── Section: Personal ──
                        _sectionCard(
                          icon: Icons.person_outline_rounded,
                          title: 'Personal Information',
                          subtitle: 'Your basic identity details',
                          children: [
                            TextFormField(
                              controller: name,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              textCapitalization: TextCapitalization.words,
                              validator: _validateName,
                              decoration: _deco(
                                hint: 'Full Name',
                                icon: Icons.person_rounded,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: email,
                              keyboardType: TextInputType.emailAddress,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validateEmail,
                              decoration: _deco(
                                hint: 'Email Address',
                                icon: Icons.email_outlined,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: phone,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validatePhone,
                              decoration: _deco(
                                hint: 'Phone Number',
                                icon: Icons.phone_outlined,
                              ),
                            ),
                          ],
                        ),

                        // ── Section: Address ──
                        _sectionCard(
                          icon: Icons.home_outlined,
                          title: 'Address Details',
                          subtitle: 'Where you are located',
                          children: [
                            TextFormField(
                              controller: place,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validatePlace,
                              decoration: _deco(
                                hint: 'Place',
                                icon: Icons.location_city_rounded,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: post,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validatePost,
                              decoration: _deco(
                                hint: 'Post Office',
                                icon: Icons.local_post_office_outlined,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: pin,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validatePin,
                              decoration: _deco(
                                hint: 'PIN Code',
                                icon: Icons.pin_drop_outlined,
                              ),
                            ),
                          ],
                        ),

                        // ── Section: Security ──
                        _sectionCard(
                          icon: Icons.lock_outline_rounded,
                          title: 'Account Security',
                          subtitle: 'Choose a strong password',
                          children: [
                            TextFormField(
                              controller: password,
                              obscureText: _obscurePassword,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validatePassword,
                              decoration: _deco(
                                hint: 'Password',
                                icon: Icons.lock_outline_rounded,
                                suffixIcon: IconButton(
                                  onPressed: () => setState(() =>
                                  _obscurePassword = !_obscurePassword),
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: Colors.white.withOpacity(.55),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: confirmPassword,
                              obscureText: _obscureConfirmPassword,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: _validateConfirmPassword,
                              decoration: _deco(
                                hint: 'Confirm Password',
                                icon: Icons.lock_reset_rounded,
                                suffixIcon: IconButton(
                                  onPressed: () => setState(() =>
                                  _obscureConfirmPassword =
                                  !_obscureConfirmPassword),
                                  icon: Icon(
                                    _obscureConfirmPassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: Colors.white.withOpacity(.55),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // ── Section: Location ──
                        _sectionCard(
                          icon: Icons.map_outlined,
                          title: 'Your Location',
                          subtitle: 'Tap the map or use current location',
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SizedBox(
                                height: 240,
                                child: FlutterMap(
                                  mapController: _mapController,
                                  options: MapOptions(
                                    initialCenter: selectedLocation ??
                                        const LatLng(11.2588, 75.7804),
                                    initialZoom: 12,
                                    onTap: (_, point) {
                                      setState(() =>
                                      selectedLocation = point);
                                      _mapController.move(point, 15);
                                    },
                                  ),
                                  children: [
                                    // ✅ OSM-COMPLIANT TILE LAYER
                                    TileLayer(
                                      urlTemplate:
                                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                      userAgentPackageName:
                                      'com.sleepsense.app',
                                      maxNativeZoom: 19,
                                    ),
                                    // ✅ REQUIRED ATTRIBUTION
                                    const RichAttributionWidget(
                                      alignment:
                                      AttributionAlignment.bottomLeft,
                                      attributions: [
                                        TextSourceAttribution(
                                          '© OpenStreetMap contributors',
                                          prependCopyright: false,
                                        ),
                                      ],
                                    ),
                                    if (selectedLocation != null)
                                      MarkerLayer(
                                        markers: [
                                          Marker(
                                            point: selectedLocation!,
                                            child: const Icon(
                                              Icons.location_on,
                                              color: Colors.red,
                                              size: 40,
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: _gettingLocation
                                    ? null
                                    : _useCurrentLocation,
                                icon: _gettingLocation
                                    ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: _cyan,
                                  ),
                                )
                                    : const Icon(
                                    Icons.my_location_rounded,
                                    color: _cyan,
                                    size: 18),
                                label: Text(
                                  _gettingLocation
                                      ? "Getting Location..."
                                      : "Use Current Location",
                                  style: TextStyle(
                                    color: _gettingLocation
                                        ? Colors.white.withOpacity(.5)
                                        : _cyan,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  side: BorderSide(
                                      color: _cyan.withOpacity(.5),
                                      width: 1.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            if (selectedLocation != null) ...[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.check_circle_rounded,
                                      color: _mint, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${selectedLocation!.latitude.toStringAsFixed(4)}, ${selectedLocation!.longitude.toStringAsFixed(4)}',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(.6),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),

                        // ── Section: Document ──
                        _sectionCard(
                          icon: Icons.file_upload_outlined,
                          title: 'Verification Document',
                          subtitle: 'Upload an ID or proof document',
                          children: [
                            GestureDetector(
                              onTap: _pickFile,
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(.03),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _selectedFile == null
                                        ? Colors.white.withOpacity(.15)
                                        : _mint.withOpacity(.5),
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: (_selectedFile == null
                                            ? _violet
                                            : _mint)
                                            .withOpacity(.2),
                                        borderRadius:
                                        BorderRadius.circular(11),
                                        border: Border.all(
                                          color: (_selectedFile == null
                                              ? _violet
                                              : _mint)
                                              .withOpacity(.4),
                                        ),
                                      ),
                                      child: Icon(
                                        _selectedFile == null
                                            ? Icons.upload_file_rounded
                                            : Icons.check_rounded,
                                        color: _selectedFile == null
                                            ? _violet
                                            : _mint,
                                        size: 22,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _selectedFile == null
                                                ? 'Tap to select a file'
                                                : 'File selected',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            _selectedFile == null
                                                ? 'PDF, DOC, DOCX, or image'
                                                : _selectedFile!.name,
                                            style: TextStyle(
                                              color: Colors.white
                                                  .withOpacity(.55),
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (_selectedFile != null)
                                      IconButton(
                                        onPressed: () => setState(() {
                                          _selectedFile = null;
                                          _webFileBytes = null;
                                        }),
                                        icon: Icon(
                                          Icons.close_rounded,
                                          color: Colors.white
                                              .withOpacity(.5),
                                          size: 20,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // ── Submit button ──────
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: _isSubmitting ? null : _submit,
                            child: Container(
                              height: 54,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [_violet, _cyan],
                                ),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: _violet.withOpacity(.45),
                                    blurRadius: 22,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: _isSubmitting
                                    ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                                    : const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Create Account',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: .3,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.arrow_forward_rounded,
                                        color: Colors.white, size: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // ── Login link ─────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: TextStyle(
                                color: Colors.white.withOpacity(.6),
                                fontSize: 13.5,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => login()),
                              ),
                              child: const Text(
                                'Sign in',
                                style: TextStyle(
                                  color: _cyan,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* 📍📍📍 LOCATION PICKER SCREEN START 📍📍📍 */
class LocationPicker extends StatefulWidget {
  final LatLng initial;
  const LocationPicker({Key? key, required this.initial}) : super(key: key);

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  late LatLng picked;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    picked = widget.initial;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pick Location"),
        backgroundColor: const Color(0xFF7c5cff),
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: picked,
          initialZoom: 13,
          onTap: (_, point) => setState(() => picked = point),
        ),
        children: [
          // ✅ OSM-COMPLIANT TILE LAYER
          TileLayer(
            urlTemplate:
            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.sleepsense.app',
            maxNativeZoom: 19,
          ),
          // ✅ REQUIRED ATTRIBUTION
          const RichAttributionWidget(
            alignment: AttributionAlignment.bottomLeft,
            attributions: [
              TextSourceAttribution(
                '© OpenStreetMap contributors',
                prependCopyright: false,
              ),
            ],
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: picked,
                child: const Icon(Icons.location_on,
                    color: Colors.red, size: 40),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7c5cff),
        onPressed: () => Navigator.pop(context, picked),
        child: const Icon(Icons.check, color: Colors.white),
      ),
    );
  }
}
/* 📍📍📍 LOCATION PICKER SCREEN END 📍📍📍 */

