// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/login.dart';
// import 'package:sleepsense/register.dart';
// void main(){
//   runApp(first());
// }
// class first extends StatelessWidget {
//   const first({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: second(),);
//   }
// }
// class second extends StatefulWidget {
//   const second({super.key});
//
//   @override
//   State<second> createState() => _secondState();
// }
//
// class _secondState extends State<second> {
//   final ip=TextEditingController(text: '192.168.29.77');
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(child: Column(children: [
//         TextField(controller: ip,
//         decoration: InputDecoration(
//           hintText: 'Enter ip',
//           border: OutlineInputBorder()
//         ),),
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           sh.setString('ip', 'http://${ip.text}:8000/myapp');
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//         }, child: Text("Submit")),
//
//       ],),),
//     );
//   }
// }
//
//
//
//
//
//








import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/login.dart';
import 'package:sleepsense/register.dart';

void main() {
  runApp(first());
}

class first extends StatelessWidget {
  const first({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SleepSense',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080d24),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7c5cff),
          brightness: Brightness.dark,
        ),
      ),
      home: second(),
    );
  }
}

class second extends StatefulWidget {
  const second({super.key});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  final ip = TextEditingController(text: '192.168.29.77');
  bool _isConnecting = false;

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _textSub = Color(0x99FFFFFF);

  Future<void> _connect() async {
    if (ip.text.trim().isEmpty) {
      _snack('Please enter a server IP', const Color(0xFFff5c7a));
      return;
    }
    setState(() => _isConnecting = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      await sh.setString('ip', 'http://${ip.text.trim()}:8000/myapp');
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => login()),
      );
    } finally {
      if (mounted) setState(() => _isConnecting = false);
    }
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Logo ────────────────────────────
                  Container(
                    width: 100,
                    height: 100,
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
                          blurRadius: 40,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.nights_stay_rounded,
                      color: Colors.white,
                      size: 46,
                    ),
                  ),
                  const SizedBox(height: 26),

                  // ── Title ───────────────────────────
                  const Text(
                    'SleepSense',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Intelligent Sleep Analysis & Fatigue Prediction',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.65),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 44),

                  // ── Setup card ──────────────────────
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.05),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: Colors.white.withOpacity(.1)),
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
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    _violet.withOpacity(.35),
                                    _cyan.withOpacity(.25),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: _violet.withOpacity(.35),
                                ),
                              ),
                              child: const Icon(Icons.dns_rounded,
                                  color: _cyan, size: 18),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Connect to Server',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -.2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Server IP Address',
                          style: TextStyle(
                            color: _textSub,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: .5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: ip,
                          keyboardType: TextInputType.url,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 15),
                          cursorColor: _cyan,
                          decoration: InputDecoration(
                            hintText: 'e.g. 192.168.29.77',
                            hintStyle: TextStyle(
                                color: Colors.white.withOpacity(.35),
                                fontSize: 14),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(
                                  left: 14, right: 6),
                              child: Text(
                                'http://',
                                style: TextStyle(
                                  color: _cyan.withOpacity(.85),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            prefixIconConstraints:
                            const BoxConstraints(minWidth: 60),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.only(
                                  right: 14, left: 6),
                              child: Text(
                                ':8000',
                                style: TextStyle(
                                  color: _cyan.withOpacity(.85),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            suffixIconConstraints:
                            const BoxConstraints(minWidth: 55),
                            filled: true,
                            fillColor: Colors.white.withOpacity(.05),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: Colors.white.withOpacity(.1)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: Colors.white.withOpacity(.1)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                              const BorderSide(color: _cyan, width: 1.5),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Port 8000 and the /myapp path are added automatically.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(.45),
                            fontSize: 11.5,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: double.infinity,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: _isConnecting ? null : _connect,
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
                                  child: _isConnecting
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
                                        'Connect',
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
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 26),
                  Text(
                    'Sleep smarter. Wake up stronger.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.4),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: .5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}