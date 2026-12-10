// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sleepsense/userhome.dart';
// import 'package:sleepsense/view_sleep_details.dart';
// class add_sleep_details extends StatefulWidget {
//   const add_sleep_details({super.key});
//
//   @override
//   State<add_sleep_details> createState() => _add_sleep_detailsState();
// }
//
// class _add_sleep_detailsState extends State<add_sleep_details> {
//   final sleep_date=TextEditingController();
//   final bedtime=TextEditingController();
//   final wakeup_time=TextEditingController();
//   final sleep_duration=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add Sleep Details'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//
//         TextField(controller: sleep_date,
//           decoration: InputDecoration(
//             hintText:  'Sleep Date (YYYY-MM-DD)',
//             border: OutlineInputBorder(),
//           ),),
//
//         TextField(controller: bedtime,
//           decoration: InputDecoration(
//             hintText: 'Bedtime (HH:mm)',
//             border: OutlineInputBorder(),
//           ),),
//           TextField(controller: wakeup_time,
//             decoration: InputDecoration(
//               hintText: 'Wake-up Time (HH:mm)',
//               border: OutlineInputBorder(),
//             ),),
//         TextField(
//           controller: sleep_duration,
//           keyboardType: TextInputType.numberWithOptions(decimal: true),
//           decoration: InputDecoration(
//             hintText: 'Sleep Duration in hours (e.g. 7.5)',
//             border: OutlineInputBorder(),
//           ),
//         ),
//
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/add_sleep_details'),
//
//             body:{
//             'uid':sh.getString('uid').toString(),
//             'sleep_date':sleep_date.text,
//             'bedtime':bedtime.text,
//             'wakeup_time':wakeup_time.text,
//             'sleep_duration':sleep_duration.text,
//           },);
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//             SnackBar(content: Text('Successfully Added'),);
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_sleep_details()));
//
//           }
//           else{
//             SnackBar(content: Text('Doesnot Added'),);
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_sleep_details()));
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
import 'package:sleepsense/view_sleep_details.dart';

class add_sleep_details extends StatefulWidget {
  const add_sleep_details({super.key});

  @override
  State<add_sleep_details> createState() => _add_sleep_detailsState();
}

class _add_sleep_detailsState extends State<add_sleep_details> {
  final sleep_date = TextEditingController();
  final bedtime = TextEditingController();
  final wakeup_time = TextEditingController();
  final sleep_duration = TextEditingController();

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
  static const Color _textSub = Color(0x99FFFFFF);

  // ── Pickers ─────────────────────────────────────
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      helpText: 'Select Sleep Date',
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
      sleep_date.text = _fmtDate(picked);
    }
  }

  Future<void> _pickTime(TextEditingController ctrl,
      {VoidCallback? onPicked, String help = 'Select Time'}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      helpText: help,
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: Theme(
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
      ),
    );
    if (picked != null) {
      ctrl.text =
      "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      if (onPicked != null) onPicked();
    }
  }

  String _fmtDate(DateTime d) =>
      "${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

  int _toMinutes(String t) {
    final p = t.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }

  // Auto-calculate duration when both times are picked
  void _autoCalcDuration() {
    if (bedtime.text.isNotEmpty && wakeup_time.text.isNotEmpty) {
      try {
        var mins = _toMinutes(wakeup_time.text) - _toMinutes(bedtime.text);
        if (mins < 0) mins += 24 * 60;
        sleep_duration.text = (mins / 60).toStringAsFixed(1);
      } catch (_) {}
    }
  }

  // ── Snack helper ────────────────────────────────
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

  // ── Submit ──────────────────────────────────────
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      _snack('Please fix the highlighted fields', _amber);
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/add_sleep_details'),
        body: {
          'uid': sh.getString('uid').toString(),
          'sleep_date': sleep_date.text,
          'bedtime': bedtime.text,
          'wakeup_time': wakeup_time.text,
          'sleep_duration': sleep_duration.text,
        },
      );
      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        _snack('Sleep details added successfully', _mint);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => view_sleep_details()),
        );
      } else {
        _snack('Failed to add sleep details', _rose);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => add_sleep_details()),
        );
      }
    } catch (_) {
      _snack('Connection error. Please check the server.', _rose);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  // ── Decorations ─────────────────────────────────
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
                      'Add Sleep Details',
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
                              Icons.bedtime_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                        ),
                        const Text(
                          'Log Your Sleep',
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
                          'Record last night\'s sleep so we can analyse your pattern',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.6),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 26),

                        // ── Date + Times ───────────
                        _sectionCard(
                          icon: Icons.calendar_month_rounded,
                          title: 'Sleep Session',
                          subtitle: 'Pick the date and timings',
                          children: [
                            TextFormField(
                              controller: sleep_date,
                              readOnly: true,
                              onTap: _pickDate,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Sleep date is required'
                                  : null,
                              decoration: _deco(
                                hint: 'Sleep Date (YYYY-MM-DD)',
                                icon: Icons.calendar_today_rounded,
                                suffixIcon: IconButton(
                                  onPressed: _pickDate,
                                  icon: Icon(Icons.edit_calendar_rounded,
                                      color: _cyan.withOpacity(.8), size: 20),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: bedtime,
                              readOnly: true,
                              onTap: () => _pickTime(bedtime,
                                  help: 'Bedtime',
                                  onPicked: _autoCalcDuration),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Bedtime is required'
                                  : null,
                              decoration: _deco(
                                hint: 'Bedtime (HH:mm)',
                                icon: Icons.nightlight_round,
                                suffixIcon: IconButton(
                                  onPressed: () => _pickTime(bedtime,
                                      help: 'Bedtime',
                                      onPicked: _autoCalcDuration),
                                  icon: Icon(Icons.access_time_rounded,
                                      color: _cyan.withOpacity(.8), size: 20),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: wakeup_time,
                              readOnly: true,
                              onTap: () => _pickTime(wakeup_time,
                                  help: 'Wake-up Time',
                                  onPicked: _autoCalcDuration),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Wake-up time is required'
                                  : null,
                              decoration: _deco(
                                hint: 'Wake-up Time (HH:mm)',
                                icon: Icons.wb_sunny_outlined,
                                suffixIcon: IconButton(
                                  onPressed: () => _pickTime(wakeup_time,
                                      help: 'Wake-up Time',
                                      onPicked: _autoCalcDuration),
                                  icon: Icon(Icons.access_time_rounded,
                                      color: _cyan.withOpacity(.8), size: 20),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // ── Duration ───────────────
                        _sectionCard(
                          icon: Icons.timer_outlined,
                          title: 'Sleep Duration',
                          subtitle: 'Auto-filled from your times — editable',
                          children: [
                            TextFormField(
                              controller: sleep_duration,
                              keyboardType: const TextInputType.numberWithOptions(
                                  decimal: true),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 15),
                              cursorColor: _cyan,
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Sleep duration is required';
                                }
                                final d = double.tryParse(v.trim());
                                if (d == null) {
                                  return 'Enter a valid number (e.g. 7.5)';
                                }
                                if (d <= 0 || d > 24) {
                                  return 'Enter between 0.1 and 24 hours';
                                }
                                return null;
                              },
                              decoration: _deco(
                                hint: 'Sleep Duration (hours, e.g. 7.5)',
                                icon: Icons.hourglass_bottom_rounded,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // ── Submit ─────────────────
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
                                      'Save Sleep Details',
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