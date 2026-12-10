import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import "package:file_picker/file_picker.dart";
import 'package:flutter/foundation.dart'; // kIsWeb
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';



import 'login.dart';
class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  final name=TextEditingController();
  final email=TextEditingController();
  final place=TextEditingController();
  final pin=TextEditingController();
  final post=TextEditingController();
  final phone=TextEditingController();

  final lat=TextEditingController();
  final long=TextEditingController();
  final photo=TextEditingController();
  final password=TextEditingController();
  final confirmPassword=TextEditingController();


  // =====================================================
  // 📸 FILE UPLOAD VARIABLES
  // =====================================================
  PlatformFile? _selectedFile;
  Uint8List? _webFileBytes;
  String? _result;
  bool _isLoading = false;



  // =====================================================
  // 📸 PICK FILE FUNCTION
  // =====================================================
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any, // Any file type allowed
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
  // =====================================================
  // 📸 END FILE PICK SECTION
  // =====================================================






  String? selectedAreaId;
  List<Map<String, String>> areaList = [];

  // 📍📍📍 LOCATION VARIABLES START 📍📍📍
  LatLng? selectedLocation;
  final MapController _mapController = MapController();
  bool _gettingLocation = false;
  // 📍📍📍 LOCATION VARIABLES END 📍📍📍

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // 📍📍📍 LOCATION LOGIC START 📍📍📍
  Future<void> _useCurrentLocation() async {
    setState(() => _gettingLocation = true);

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showSnack("Enable location services", Colors.orange);
        setState(() => _gettingLocation = false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showSnack("Location permission denied", Colors.red);
        setState(() => _gettingLocation = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      LatLng current =
      LatLng(position.latitude, position.longitude);
      setState(() {
        selectedLocation = current;
        _gettingLocation = false;
      });

      _mapController.move(current, 15);
      _showSnack("Location captured successfully", Colors.green);
    } catch (e) {
      _showSnack("Error getting location", Colors.red);
      setState(() => _gettingLocation = false);
    }
  }
  // 📍📍📍 LOCATION LOGIC END 📍📍📍

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Registration'),),
        body:
        SingleChildScrollView(child:  Center(child: Column(children: [
          TextField(controller: name,
            decoration: InputDecoration(
                hintText: 'Enter name',
                border: OutlineInputBorder()
            ),),
          TextField(controller: email,
            decoration: InputDecoration(
                hintText: 'Enter email',
                border: OutlineInputBorder()
            ),), TextField(controller: phone,
            decoration: InputDecoration(
                hintText: 'Enter phone',
                border: OutlineInputBorder()
            ),), TextField(controller: place,
            decoration: InputDecoration(
                hintText: 'Enter place',
                border: OutlineInputBorder()
            ),), TextField(controller: pin,
            decoration: InputDecoration(
                hintText: 'Enter pin',
                border: OutlineInputBorder()
            ),), TextField(controller: post,
            decoration: InputDecoration(
                hintText: 'Enter post',
                border: OutlineInputBorder()
            ),), TextField(controller: password,
            decoration: InputDecoration(
                hintText: 'Enter password',
                border: OutlineInputBorder()
            ),),
          TextField(controller: confirmPassword,
            decoration: InputDecoration(
                hintText: 'Enter confirm Password',
                border: OutlineInputBorder()
            ),),
          // =====================================================
          // 📸 FILE SELECTOR BUTTON + PREVIEW
          // =====================================================
          ElevatedButton.icon(
            icon: Icon(Icons.upload_file),
            label: Text("Select File"),
            onPressed: _pickFile,
          ),
          if (_selectedFile != null) ...[
            SizedBox(height: 10),
            Text("Selected: ${_selectedFile!.name}"),
          ],
          // =====================================================
          // 📸 END FILE SELECTOR
          // =====================================================




          // 🗺️🗺️🗺️ MAP LOCATION UI START 🗺️🗺️🗺️
          SizedBox(
            height: 250,
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: selectedLocation ??
                    LatLng(11.2588, 75.7804),
                initialZoom: 12,
                onTap: (_, point) {
                  setState(() => selectedLocation = point);
                  _mapController.move(point, 15);
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                  'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: const ['a', 'b', 'c'],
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
          // 🗺️🗺️🗺️ MAP LOCATION UI END 🗺️🗺️🗺️

          const SizedBox(height: 12),
          const SizedBox(height: 12),

          // 📍📍📍 USE CURRENT LOCATION BUTTON START 📍📍📍
          ElevatedButton.icon(
            onPressed:
            _gettingLocation ? null : _useCurrentLocation,
            icon: _gettingLocation
                ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
                : const Icon(Icons.my_location),
            label: Text(_gettingLocation
                ? "Getting Location..."
                : "Use Current Location"),
          ),
          // 📍📍📍 USE CURRENT LOCATION BUTTON END 📍📍📍




          ElevatedButton(onPressed: () async{
            SharedPreferences sh=await SharedPreferences.getInstance();
            // var data = await http.post(Uri.parse('${sh.getString('ip')}/user_register'),
            //     body:{
            //       'name' : name.text,
            //       'email' : email.text,
            //       'password' : password.text,
            //       'place' : place.text,
            //       'post' : post.text,
            //       'pin' : pin.text,
            //       'phone' : phone.text,
            //       'confirmPassword' : confirmPassword.text,
            //       "latitude": selectedLocation!.latitude.toString(),
            //       "longitude": selectedLocation!.longitude.toString(),
            //
            //     }
            // );
            // var decoded=jsonDecode(data.body);



            // =====================================================
            // 🌐 SERVER REQUEST (POST to Django)
            // =====================================================
            var request =   await http.MultipartRequest(
                'POST',
                Uri.parse('${sh.getString('ip')}/user_register')
            );

            // 🔹 Normal Form Data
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



            // 'name' : name.text,
            //       'email' : email.text,
            //       'password' : password.text,
            //       'place' : place.text,
            //       'post' : post.text,
            //       'pin' : pin.text,
            //       'phone' : phone.text,
            //       'confirmPassword' : confirmPassword.text,
            //       "latitude": selectedLocation!.latitude.toString(),
            //       "longitude": selectedLocation!.longitude.toString(),
            // 🔹 File Upload Part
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
            // =====================================================
            // 🌐 END SERVER UPLOAD SECTION
            // =====================================================

            // var response = await request.send();

            var streamedResponse =await request.send();
            var response = await http.Response.fromStream(streamedResponse);

            var decodedata=jsonDecode(response.body);
            if (decodedata['status']=='Successfully added'){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
            }
            else if(decodedata['status']=='Password Mismatch'){
              _showSnack("Password Mismatch",Colors.red);
            }
            else{
              _showSnack("Enter Valid Data",Colors.red);
            }
          }, child: Text("Register")),

ElevatedButton(onPressed: (){
  Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
}
    , child: Text('Login'))
        ],),),)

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
        backgroundColor: Colors.green,
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: picked,
          initialZoom: 13,
          onTap: (_, point) => setState(() => picked = point),
        ),
        children: [
          TileLayer(
            urlTemplate:
            'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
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
        onPressed: () => Navigator.pop(context, picked),
        child: const Icon(Icons.check),
      ),
    );
  }
}
/* 📍📍📍 LOCATION PICKER SCREEN END 📍📍📍 */