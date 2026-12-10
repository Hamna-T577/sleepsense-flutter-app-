// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/register.dart';
// import 'package:sleepsense/userhome.dart';
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final username=TextEditingController();
//   final password=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Login'),),
//       body: Center(child: Column(children: [
//         TextField(controller: username,
//         decoration: InputDecoration(
//           hintText: 'Username',
//           border: OutlineInputBorder(),
//         ),),
//         TextField(controller: password,
//           decoration: InputDecoration(
//             hintText: "Password",
//             border: OutlineInputBorder(),
//           ),),
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/user_login'),
//
//               body :{
//             'username':username.text,
//             'password':password.text,
//               });
//
//             var decoded=jsonDecode(data.body);
//               if(decoded['status']=='ok'){
//                 sh.setString('uid', decoded['uid']).toString();
//                 Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//               }
//               else if(decoded['status']=='doesnot exists'){
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar( content: Text('Doesnot exists')),);
//               }
//               else if(decoded['status']=='Enter Valid data'){
//                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enter valid data")));
//               }
//               else{
//                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('enter data')));
//               }
//
//
//               }, child: Text('Login')),
//         ElevatedButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>register()));
//         }, child: Text('Register')),
//
//       ],),),
//     );
//   }
// }


















import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/register.dart';
import 'package:sleepsense/userhome.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final username = TextEditingController();
  final password = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _rose = Color(0xFFff5c7a);
  static const Color _mint = Color(0xFF34d399);
  static const Color _textSub = Color(0x99FFFFFF);

  // ── Validators ─────────────────────────────────
  String? _validateUsername(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Username is required';
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(t)) {
      return 'Enter a valid email (e.g. user@example.com)';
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

  // ── Login ──────────────────────────────────────
  Future<void> _doLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _isLoading = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/user_login'),
        body: {
          'username': username.text,
          'password': password.text,
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        sh.setString('uid', decoded['uid']).toString();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => userhome()),
        );
      } else if (decoded['status'] == 'doesnot exists') {
        _snack('Account does not exist. Please register.', _rose);
      } else if (decoded['status'] == 'Enter Valid data') {
        _snack('Please enter valid credentials', _rose);
      } else {
        _snack('Something went wrong. Please try again.', _rose);
      }
    } catch (e) {
      _snack('Connection error. Please check your server.', _rose);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _snack(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle:
      TextStyle(color: Colors.white.withOpacity(.35), fontSize: 14),
      prefixIcon: Icon(icon, color: _cyan.withOpacity(.85), size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white.withOpacity(.05),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _rose, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _rose, width: 1.5),
      ),
      errorStyle: const TextStyle(
          color: _rose, fontSize: 11.5, fontWeight: FontWeight.w500),
    );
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
          child: Center(
            child: SingleChildScrollView(
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ── Glow logo ──────────────
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [_violet, _cyan],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _violet.withOpacity(.55),
                            blurRadius: 36,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.nights_stay_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 22),

                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.8,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in to continue your sleep journey',
                      style: TextStyle(
                        color: Colors.white.withOpacity(.6),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ── Form card ──────────────
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.05),
                        borderRadius: BorderRadius.circular(22),
                        border:
                        Border.all(color: Colors.white.withOpacity(.1)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.3),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'USERNAME',
                            style: TextStyle(
                              color: _textSub,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: username,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 15),
                            cursorColor: _cyan,
                            validator: _validateUsername,
                            decoration: _fieldDecoration(
                              hint: 'Enter your username',
                              icon: Icons.person_outline_rounded,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'PASSWORD',
                            style: TextStyle(
                              color: _textSub,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: password,
                            obscureText: _obscurePassword,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 15),
                            cursorColor: _cyan,
                            validator: _validatePassword,
                            decoration: _fieldDecoration(
                              hint: 'Enter your password',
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
                          const SizedBox(height: 26),
                          SizedBox(
                            width: double.infinity,
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: _isLoading ? null : _doLogin,
                                child: Container(
                                  height: 52,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [_violet, _cyan],
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _violet.withOpacity(.45),
                                        blurRadius: 20,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: _isLoading
                                        ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child:
                                      CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: Colors.white,
                                      ),
                                    )
                                        : const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Sign In',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: .3,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(
                                            Icons.arrow_forward_rounded,
                                            color: Colors.white,
                                            size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // ── Register link ──────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors.white.withOpacity(.6),
                            fontSize: 13.5,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => register()),
                            );
                          },
                          child: const Text(
                            'Create one',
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
        ),
      ),
    );
  }
}