// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// class add_complaint extends StatefulWidget {
//   const add_complaint({super.key});
//
//   @override
//   State<add_complaint> createState() => _add_complaintState();
// }
//
// class _add_complaintState extends State<add_complaint> {
//   final complaint=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add Complaint'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//       body: Center(child: Column(children: [
//         TextField(controller: complaint,
//         decoration: InputDecoration(
//           hintText: "ADD Complaint",
//           border: OutlineInputBorder(),
//         ),),
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/add_complaint'),
//
//
//               body:{
//             'uid':sh.getString('uid').toString(),
//             'complaint':complaint.text,
//
//           },);
//           var decoded=jsonDecode(data.body);
//           if(decoded['status']=='ok'){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//             SnackBar(content: Text('Complaint added successfully'),);
//           }
//           else{
//             SnackBar(content: Text('Complaint Not Added'),);
//           }
//         }, child: Text('Submit'))
//       ],),),
//
//     );
//   }
// }



















import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';

class add_complaint extends StatefulWidget {
  const add_complaint({super.key});

  @override
  State<add_complaint> createState() => _add_complaintState();
}

class _add_complaintState extends State<add_complaint> {
  final complaint = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;

  // ── Palette ─────────────────────────────────────
  static const Color _bgDark = Color(0xFF080d24);
  static const Color _bgMid = Color(0xFF121838);
  static const Color _bgEnd = Color(0xFF1a1540);
  static const Color _violet = Color(0xFF7c5cff);
  static const Color _cyan = Color(0xFF22d3ee);
  static const Color _mint = Color(0xFF34d399);
  static const Color _rose = Color(0xFFff5c7a);
  static const Color _amber = Color(0xFFffb020);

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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      _snack('Please fix the highlighted fields', _amber);
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/add_complaint'),
        body: {
          'uid': sh.getString('uid').toString(),
          'complaint': complaint.text,
        },
      );
      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        _snack('Complaint submitted successfully', _mint);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => userhome()),
        );
      } else {
        _snack('Failed to submit complaint. Please try again.', _rose);
      }
    } catch (_) {
      _snack('Connection error. Please check the server.', _rose);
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
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => userhome()),
                        );
                      },
                      icon: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white, size: 24),
                    ),
                    const Text(
                      'Add Complaint',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ── Hero ───────────────────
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
                              Icons.feedback_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                        ),
                        const Text(
                          'Share Your Complaint',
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
                          'Your mentor will review and respond to your concern',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.6),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 26),

                        // ── Tip box ────────────────
                        Container(
                          padding: const EdgeInsets.all(14),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: _amber.withOpacity(.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: _amber.withOpacity(.25), width: 1),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.lightbulb_outline_rounded,
                                  color: _amber, size: 18),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Be clear and specific about the issue. '
                                      'Include when it happened and what you expected.',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(.75),
                                    fontSize: 12.5,
                                    height: 1.45,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ── Complaint field ────────
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.04),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(.08)),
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
                                      borderRadius:
                                      BorderRadius.circular(10),
                                      border: Border.all(
                                          color: _violet.withOpacity(.35)),
                                    ),
                                    child: const Icon(
                                        Icons.chat_bubble_outline_rounded,
                                        color: _cyan,
                                        size: 18),
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Your Complaint',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -.2,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: complaint,
                                maxLines: 6,
                                maxLength: 500,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 15),
                                cursorColor: _cyan,
                                textCapitalization:
                                TextCapitalization.sentences,
                                validator: (v) {
                                  final t = v?.trim() ?? '';
                                  if (t.isEmpty) {
                                    return 'Please write your complaint';
                                  }
                                  if (t.length < 10) {
                                    return 'Please add more detail (min 10 chars)';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText:
                                  'Describe your complaint in detail...',
                                  hintStyle: TextStyle(
                                      color: Colors.white.withOpacity(.35),
                                      fontSize: 14),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(.05),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 15),
                                  counterStyle: TextStyle(
                                      color: Colors.white.withOpacity(.4),
                                      fontSize: 11),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color:
                                        Colors.white.withOpacity(.1)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color:
                                        Colors.white.withOpacity(.1)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: _cyan, width: 1.5),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: _rose, width: 1.2),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: _rose, width: 1.5),
                                  ),
                                  errorStyle: const TextStyle(
                                      color: _rose, fontSize: 11.5),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 8),

                        // ── Submit button ──────────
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
                                      'Submit Complaint',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: .3,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.send_rounded,
                                        color: Colors.white, size: 18),
                                  ],
                                ),
                              ),
                            ),
                          ),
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