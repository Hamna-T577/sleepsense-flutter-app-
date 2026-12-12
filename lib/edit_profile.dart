// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:sleepsense/userhome.dart';
// import 'package:sleepsense/view_profile.dart';
//
// class edit_profile extends StatefulWidget {
//   final Joke? profile;
//   const edit_profile({super.key, this.profile});
//
//   @override
//   State<edit_profile> createState() => _edit_profileState();
// }
//
// class _edit_profileState extends State<edit_profile> {
//
//   final name  = TextEditingController();
//   final email = TextEditingController();
//   final phone = TextEditingController();
//   final place = TextEditingController();
//   final post  = TextEditingController();
//   final pin   = TextEditingController();
//   final lat   = TextEditingController();
//   final long  = TextEditingController();
//   final photo = TextEditingController();
//
//   bool _isSaving = false;
//
//   @override
//   void initState() {
//     super.initState();
//     final p = widget.profile;
//     if (p != null) {
//       name.text  = p.name;
//       email.text = p.email;
//       phone.text = p.phone;
//       place.text = p.place;
//       post.text  = p.post;
//       pin.text   = p.pin;
//       lat.text   = p.lat;
//       long.text  = p.long;
//       photo.text = p.photo;
//     }
//   }
//
//   @override
//   void dispose() {
//     name.dispose();
//     email.dispose();
//     phone.dispose();
//     place.dispose();
//     post.dispose();
//     pin.dispose();
//     lat.dispose();
//     long.dispose();
//     photo.dispose();
//     super.dispose();
//   }
//
//   void _snack(String msg, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg), backgroundColor: color),
//     );
//   }
//
//   Future<void> _save() async {
//     if (name.text.trim().isEmpty || email.text.trim().isEmpty) {
//       _snack("Name and Email cannot be empty", Colors.orange);
//       return;
//     }
//
//     setState(() => _isSaving = true);
//     try {
//       final sh  = await SharedPreferences.getInstance();
//       final ip  = sh.getString('ip').toString();
//       final uid = sh.getString('uid').toString();
//
//       final data = await http.post(
//         Uri.parse('$ip/user_edit_profile_post'),
//         body: {
//           'uid':   uid,
//           'name':  name.text,
//           'email': email.text,
//           'phone': phone.text,
//           'place': place.text,
//           'post':  post.text,
//           'pin':   pin.text,
//           'lat':   lat.text,
//           'long':  long.text,
//         },
//       );
//
//       final decoded = jsonDecode(data.body);
//       if (decoded['status'] == 'ok') {
//         _snack("Profile updated successfully", Colors.green);
//         Navigator.pop(context);
//       } else {
//         _snack(decoded['message'] ?? "Update failed. Please try again.", Colors.red);
//       }
//     } catch (e) {
//       _snack("Connection error: $e", Colors.red);
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }
//
//   Future<void> _openLocation() async {
//     if (lat.text.isEmpty || long.text.isEmpty) {
//       _snack("Location not available", Colors.orange);
//       return;
//     }
//     final url  = "https://www.google.com/maps/?q=${lat.text},${long.text}";
//     final uri  = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       _snack("Could not open map", Colors.red);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Edit Profile'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: name,
//               decoration: const InputDecoration(
//                 labelText: "Name",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.person),
//               ),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: email,
//               keyboardType: TextInputType.emailAddress,
//               decoration: const InputDecoration(
//                 labelText: "Email",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.email),
//               ),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: phone,
//               keyboardType: TextInputType.phone,
//               decoration: const InputDecoration(
//                 labelText: "Phone",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.phone),
//               ),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: place,
//               decoration: const InputDecoration(
//                 labelText: "Place",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.location_city),
//               ),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: post,
//               decoration: const InputDecoration(
//                 labelText: "Post",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.local_post_office),
//               ),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: pin,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: "Pin",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.pin_drop),
//               ),
//             ),
//             const SizedBox(height: 24),
//             SizedBox(
//               width: double.infinity,
//               height: 48,
//               child: ElevatedButton(
//                 onPressed: _isSaving ? null : _save,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.deepPurple,
//                   foregroundColor: Colors.white,
//                 ),
//                 child: _isSaving
//                     ? const SizedBox(
//                   height: 20, width: 20,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2, color: Colors.white,
//                   ),
//                 )
//                     : const Text("Save Changes",
//                     style: TextStyle(fontSize: 16)),
//               ),
//             ),
//             const SizedBox(height: 12),
//             SizedBox(
//               width: double.infinity,
//               height: 48,
//               child: OutlinedButton.icon(
//                 onPressed: _openLocation,
//                 icon: const Icon(Icons.location_on),
//                 label: const Text("View Location"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }













import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:sleepsense/view_profile.dart';

class edit_profile extends StatefulWidget {
  final Joke? profile;
  const edit_profile({super.key, this.profile});

  @override
  State<edit_profile> createState() => _edit_profileState();
}

class _edit_profileState extends State<edit_profile> {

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
      SnackBar(
        content: Text(msg,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── Save profile ──────────────────────────────────
  Future<void> _save() async {
    if (name.text.trim().isEmpty || email.text.trim().isEmpty) {
      _snack('Name and Email cannot be empty', _amber);
      return;
    }

    setState(() => _isSaving = true);
    try {
      final sh  = await SharedPreferences.getInstance();
      final ip  = sh.getString('ip').toString();
      final uid = sh.getString('uid').toString();

      final data = await http.post(
        Uri.parse('$ip/user_edit_profile_post'),
        body: {
          'uid':   uid,
          'name':  name.text,
          'email': email.text,
          'phone': phone.text,
          'place': place.text,
          'post':  post.text,
          'pin':   pin.text,
          'lat':   lat.text,
          'long':  long.text,
        },
      );

      final decoded = jsonDecode(data.body);
      if (decoded['status'] == 'ok') {
        _snack(
          decoded['message']?.toString() ?? 'Profile updated successfully',
          _mint,
        );
        Navigator.pop(context, true);
      } else {
        _snack(
          decoded['message']?.toString() ?? 'Update failed. Please try again.',
          _rose,
        );
      }
    } catch (e) {
      _snack('Connection error: $e', _rose);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _openLocation() async {
    if (lat.text.isEmpty || long.text.isEmpty) {
      _snack('Location not available', _amber);
      return;
    }
    final url = 'https://www.google.com/maps/?q=${lat.text},${long.text}';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _snack('Could not open map', _rose);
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
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    children: [
                      _buildHeaderChip(),
                      const SizedBox(height: 20),
                      _sectionTitle('Personal', 'Update your basic details'),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: name,
                        label: 'Name',
                        icon: Icons.person_rounded,
                      ),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: email,
                        label: 'Email',
                        icon: Icons.email_rounded,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: phone,
                        label: 'Phone',
                        icon: Icons.phone_rounded,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 20),
                      _sectionTitle('Location', 'Where are you based?'),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: place,
                        label: 'Place',
                        icon: Icons.location_city_rounded,
                      ),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: post,
                        label: 'Post',
                        icon: Icons.local_post_office_rounded,
                      ),
                      const SizedBox(height: 12),
                      _glassField(
                        controller: pin,
                        label: 'Pin',
                        icon: Icons.pin_drop_rounded,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 28),
                      _buildSaveButton(),
                      const SizedBox(height: 12),
                      _buildLocationButton(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Top bar ───────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Edit Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                    )),
                SizedBox(height: 2),
                Text('Keep your information up to date',
                    style: TextStyle(
                      color: _textSub,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Small header chip ─────────────────────────────
  Widget _buildHeaderChip() {
    final p = widget.profile;
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _violet.withOpacity(.3),
              _bgMid,
              _cyan.withOpacity(.12),
            ],
          ),
          border: Border.all(color: Colors.white.withOpacity(.1)),
        ),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_violet, _cyan]),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _violet.withOpacity(.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(Icons.edit_rounded,
                  color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Editing profile',
                      style: TextStyle(
                        color: _textSub,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: .5,
                      )),
                  const SizedBox(height: 3),
                  Text(
                    p?.email ?? 'your account',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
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

  // ── Styled text field ─────────────────────────────
  Widget _glassField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      cursorColor: _cyan,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.white.withOpacity(.55),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: const TextStyle(
          color: _cyan,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        prefixIcon: Icon(icon, color: _cyan, size: 20),
        filled: true,
        fillColor: Colors.white.withOpacity(.05),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _cyan, width: 1.5),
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
              fontSize: 15,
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

  // ── Gradient save button ──────────────────────────
  Widget _buildSaveButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_violet, _cyan]),
        borderRadius: BorderRadius.circular(14),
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
          onTap: _isSaving ? null : _save,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: _isSaving
                ? const SizedBox(
              width: 22, height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                valueColor: AlwaysStoppedAnimation(Colors.white),
              ),
            )
                : const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_rounded,
                    color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Save Changes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Outlined location button ──────────────────────
  Widget _buildLocationButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: _openLocation,
        icon: const Icon(Icons.location_on_rounded, size: 18),
        label: const Text('View Location'),
        style: OutlinedButton.styleFrom(
          foregroundColor: _cyan,
          side: BorderSide(color: _cyan.withOpacity(.55)),
          backgroundColor: _cyan.withOpacity(.08),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: .2,
          ),
        ),
      ),
    );
  }
}