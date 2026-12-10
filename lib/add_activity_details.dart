// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// import 'package:sleepsense/view_activity_details.dart';
// import 'package:sleepsense/view_sleep_details.dart';
// class add_activity_details extends StatefulWidget {
//   const add_activity_details({super.key});
//
//   @override
//   State<add_activity_details> createState() => _add_sleep_detailsState();
// }
//
// class _add_sleep_detailsState extends State<add_activity_details> {
//   final activity_date=TextEditingController();
//   final physical_activity=TextEditingController();
//   final screen_time=TextEditingController();
//   final daily_routine=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add activity Details'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//
//         TextField(controller: activity_date,
//           decoration: InputDecoration(
//             hintText: 'activity date',
//             border: OutlineInputBorder(),
//           ),),
//
//         TextField(controller: physical_activity,
//           decoration: InputDecoration(
//             hintText: 'Physical Activity',
//             border: OutlineInputBorder(),
//           ),),
//           TextField(controller: screen_time,
//             decoration: InputDecoration(
//               hintText: 'Screen time',
//               border: OutlineInputBorder(),
//             ),),
//           TextField(controller: daily_routine,
//               decoration: InputDecoration(
//                 hintText: 'Daily Routine',
//                 border: OutlineInputBorder(),
//               ),),
//
//
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/add_activity_details'),
//
//             body:{
//             'uid':sh.getString('uid').toString(),
//             'activity_date':activity_date.text,
//             'physical_activity':physical_activity.text,
//             'screen_time':screen_time.text,
//             'daily_routine':daily_routine.text,
//           },);
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//             ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Successfully Added'),),);
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_activity_details()));
//
//           }
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Doesnot Added'),),);
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_activity_details()));
//           }
//
//
//         }, child: Text('Submit'))
//
//       ],
//       ),),
//
//     );
//   }
// }














import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/userhome.dart';
import 'package:sleepsense/view_activity_details.dart';
import 'package:sleepsense/view_sleep_details.dart';

class add_activity_details extends StatefulWidget {
  const add_activity_details({super.key});

  @override
  State<add_activity_details> createState() => _add_sleep_detailsState();
}

class _add_sleep_detailsState extends State<add_activity_details> {
  final activity_date = TextEditingController();
  final physical_activity = TextEditingController();
  final screen_time = TextEditingController();
  final daily_routine = TextEditingController();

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

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      helpText: 'Select Activity Date',
      builder: (ctx, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: _cyan,
            onPrimary: Colors.black,
            surface: Color(0xFF1a1540),
            onSurface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      activity_date.text =
      "${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      _snack('Please fix the highlighted fields', _amber);
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/add_activity_details'),
        body: {
          'uid': sh.getString('uid').toString(),
          'activity_date': activity_date.text,
          'physical_activity': physical_activity.text,
          'screen_time': screen_time.text,
          'daily_routine': daily_routine.text,
        },
      );
      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        _snack('Activity details added successfully', _mint);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => view_activity_details()),
        );
      } else {
        _snack('Failed to add activity details', _rose);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => add_activity_details()),
        );
      }
    } catch (_) {
      _snack('Connection error. Please check the server.', _rose);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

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
      errorStyle: const TextStyle(color: _rose, fontSize: 11.5),
    );
  }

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
                      'Add Activity Details',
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
                              Icons.directions_run_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                        ),
                        const Text(
                          'Log Your Day',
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
                          'Share your physical activity and screen time for the day',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.6),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 26),

                        // ── Date ───────────────────
                        _sectionCard(
                          icon: Icons.calendar_month_rounded,
                          title: 'Activity Date',
                          subtitle: 'Which day are you logging?',
                          children: [
                            TextFormField(
                              controller: activity_date,
                              readOnly: true,
                              onTap: _pickDate,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Activity date is required'
                                  : null,
                              decoration: _deco(
                                hint: 'Activity Date (YYYY-MM-DD)',
                                icon: Icons.calendar_today_rounded,
                                suffixIcon: IconButton(
                                  onPressed: _pickDate,
                                  icon: Icon(Icons.edit_calendar_rounded,
                                      color: _cyan.withOpacity(.8), size: 20),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // ── Physical + screen time ──
                        _sectionCard(
                          icon: Icons.fitness_center_rounded,
                          title: 'Physical Activity',
                          subtitle: 'What did you do today?',
                          children: [
                            TextFormField(
                              controller: physical_activity,
                              maxLines: 3,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              textCapitalization:
                              TextCapitalization.sentences,
                              validator: (v) {
                                final t = v?.trim() ?? '';
                                if (t.isEmpty) {
                                  return 'Physical activity is required';
                                }
                                if (t.length < 3) {
                                  return 'Please describe your activity';
                                }
                                return null;
                              },
                              decoration: _deco(
                                hint:
                                'e.g. 30 min walk, gym session, yoga...',
                                icon: Icons.directions_walk_rounded,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: screen_time,
                              keyboardType:
                              const TextInputType.numberWithOptions(
                                  decimal: true),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Screen time is required';
                                }
                                final d = double.tryParse(v.trim());
                                if (d == null) {
                                  return 'Enter a number (e.g. 2.5)';
                                }
                                if (d < 0) {
                                  return 'Screen time cannot be negative';
                                }
                                if (d > 24) {
                                  return 'Cannot exceed 24 hours in a day';
                                }
                                return null;
                              },
                              decoration: _deco(
                                hint: 'Screen Time (hours, e.g. 2.5)',
                                icon: Icons.phone_iphone_rounded,
                              ),
                            ),
                          ],
                        ),

                        // ── Daily routine ──────────
                        _sectionCard(
                          icon: Icons.event_note_rounded,
                          title: 'Daily Routine',
                          subtitle: 'Briefly describe your day',
                          children: [
                            TextFormField(
                              controller: daily_routine,
                              maxLines: 3,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              textCapitalization:
                              TextCapitalization.sentences,
                              validator: (v) {
                                final t = v?.trim() ?? '';
                                if (t.isEmpty) {
                                  return 'Daily routine is required';
                                }
                                if (t.length < 5) {
                                  return 'Add a few more details (5+ chars)';
                                }
                                return null;
                              },
                              decoration: _deco(
                                hint:
                                'e.g. Work 9–5, evening walk, read before bed...',
                                icon: Icons.schedule_rounded,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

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
                                      'Save Activity',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: .3,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.check_rounded,
                                        color: Colors.white, size: 20),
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
