// import 'package:flutter/material.dart';
// import 'package:sleepsense/add_activity_details.dart';
// import 'package:sleepsense/view_activity_details.dart';
// import 'package:sleepsense/view_profile.dart';
// import 'package:sleepsense/view_reply.dart';
// import 'package:sleepsense/view_sleep_details.dart';
// import 'package:sleepsense/ai/view_ai_fatigue_reports.dart';
// import 'package:sleepsense/view_suggestions.dart';
// import 'add_complaint.dart';
// import 'add_sleep_details.dart';
// class userhome extends StatefulWidget {
//   const userhome({super.key});
//
//   @override
//   State<userhome> createState() => _userhomeState();
// }
//
// class _userhomeState extends State<userhome> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Userhome'),),
//       drawer: Drawer(
//         child: Column(children: [
//           ListTile(title: Text("home"), onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//           },),
//           ListTile(title: Text('Profile'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_profile()));
//           },),
//           ListTile(title: Text('add sleep details'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_sleep_details()));
//           },),
//           ListTile(title: Text('view sleep details'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_sleep_details()));
//           },),
//           ListTile(title: Text('add activity details'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_activity_details()));
//           },),
//           ListTile(title: Text('view activity details'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_activity_details()));
//           },),
//           ListTile(title: Text('Add complaint'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_complaint()));
//           },),
//
//           ListTile(title: Text('View complaint reply'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=> view_suggestions()));
//           },),
//
//           ListTile(title: Text('View complaint reply'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_reply()));
//           },),
//
//
//           ListTile(
//             leading: Icon(Icons.analytics),
//             title: Text('View AI Fatigue Reports'),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ViewAiFatigueReports(),
//                 ),
//               );
//             },
//           ),
//
//
//         ],),
//
//
//         ),
//
//       );
//
//
//
//   }
// }









import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleepsense/add_activity_details.dart';
import 'package:sleepsense/view_activity_details.dart';
import 'package:sleepsense/view_profile.dart';
import 'package:sleepsense/view_reply.dart';
import 'package:sleepsense/view_sleep_details.dart';
import 'package:sleepsense/view_suggestions.dart';
import 'package:sleepsense/ai/view_ai_fatigue_reports.dart';
import 'add_complaint.dart';
import 'add_sleep_details.dart';

class userhome extends StatefulWidget {
  const userhome({super.key});

  @override
  State<userhome> createState() => _userhomeState();
}

class _userhomeState extends State<userhome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // ── Brand palette ───────────────────────────────
  static const Color _bgDark     = Color(0xFF080d24);
  static const Color _bgMid      = Color(0xFF121838);
  static const Color _bgEnd      = Color(0xFF1a1540);
  static const Color _violet     = Color(0xFF7c5cff);
  static const Color _cyan       = Color(0xFF22d3ee);
  static const Color _mint       = Color(0xFF34d399);
  static const Color _amber      = Color(0xFFffb020);
  static const Color _rose       = Color(0xFFff5c7a);
  static const Color _surface    = Color(0xFF151a3d);
  static const Color _textSub    = Color(0x99FFFFFF);

  // ── Decorative images (kept) ────────────────────
  static const String _heroImage =
      'https://images.unsplash.com/photo-1540518614846-7eded433c457?w=900&auto=format&fit=crop&q=80';
  static const String _aiImage =
      'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=400&auto=format&fit=crop&q=80';
  static const String _tipImage =
      'https://images.unsplash.com/photo-1544027993-37dbfe43562a?w=200&auto=format&fit=crop&q=80';
  static const String _spotlightImage =
      'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900&auto=format&fit=crop&q=80';

  // ── Dynamic user data ──────────────────────────
  String? _profileImageUrl;     // fetched from /view_profile
  int _suggestionCount = 0;     // total suggestions from mentor
  int _lastSeenSuggestionCount = 0; // last seen count (from prefs)

  bool get _hasUnreadSuggestions =>
      _suggestionCount > _lastSeenSuggestionCount;

  @override
  void initState() {
    super.initState();
    _loadProfilePhoto();
    _checkUnreadSuggestions();
  }

  // ══════════════════════════════════════════════
  // 👤 LOAD USER PROFILE PHOTO
  // ══════════════════════════════════════════════
  Future<void> _loadProfilePhoto() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ip = prefs.getString("ip").toString();
      final uid = prefs.getString('uid').toString();
      final response = await http.post(
        Uri.parse('$ip/view_profile'),
        body: {"uid": uid},
      );
      final data = json.decode(response.body);

      String? photo;
      final msg = data["message"];
      if (msg is List && msg.isNotEmpty) {
        photo = msg[0]["photo"]?.toString();
      } else if (msg is Map) {
        photo = msg["photo"]?.toString();
      }

      if (photo != null &&
          photo.isNotEmpty &&
          photo != 'null' &&
          photo != 'None') {
        if (!photo.startsWith('http')) {
          // Strip /myapp suffix so media URLs resolve from server root
          String base = ip.endsWith('/myapp')
              ? ip.substring(0, ip.length - 6)
              : ip;
          if (!photo.startsWith('/')) photo = '/$photo';
          photo = '$base$photo';
        }
        if (mounted) setState(() => _profileImageUrl = photo);
      }
    } catch (_) {
      // Silent fallback to gradient avatar
    }
  }

  // ══════════════════════════════════════════════
  // 🔔 CHECK UNREAD SUGGESTIONS
  // ══════════════════════════════════════════════
  Future<void> _checkUnreadSuggestions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ip = prefs.getString("ip").toString();
      final uid = prefs.getString('uid').toString();
      final response = await http.post(
        Uri.parse('$ip/view_suggestions'),
        body: {"uid": uid},
      );
      final data = json.decode(response.body);
      final count = (data["message"] as List).length;
      final lastSeen = prefs.getInt('lastSeenSuggestionCount') ?? 0;

      if (mounted) {
        setState(() {
          _suggestionCount = count;
          _lastSeenSuggestionCount = lastSeen;
        });
      }
    } catch (_) {
      // Silent fail — badge simply won't show
    }
  }

  // ══════════════════════════════════════════════
  // 💡 OPEN SUGGESTIONS (marks as seen)
  // ══════════════════════════════════════════════
  Future<void> _openSuggestions() async {
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('lastSeenSuggestionCount', _suggestionCount);
    if (mounted) {
      setState(() => _lastSeenSuggestionCount = _suggestionCount);
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const view_suggestions()),
    );
  }

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning';
    if (h < 17) return 'Good Afternoon';
    if (h < 21) return 'Good Evening';
    return 'Good Night';
  }

  // ── Navigation helpers ──────────────────────────
  void _open(Widget page) {
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();

  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _surface,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: _rose, size: 22),
            SizedBox(width: 10),
            Text('Logout',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18)),
          ],
        ),
        content: Text(
          'Are you sure you want to log out of SleepSense?',
          style:
          TextStyle(color: Colors.white.withOpacity(.75), height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel',
                style: TextStyle(
                    color: Colors.white70, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _rose,
              foregroundColor: Colors.white,
              padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Logout',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );

    if (!mounted) return;
    if (ok == true) {
      // Clear suggestion-seen state so next user starts fresh
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('lastSeenSuggestionCount');
      if (!mounted) return;
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  // ── Reusable network image with graceful fallback ──
  Widget _netImage(
      String url, {
        BoxFit fit = BoxFit.cover,
        Widget? fallback,
        double? width,
        double? height,
      }) {
    return Image.network(
      url,
      fit: fit,
      width: width,
      height: height,
      loadingBuilder: (ctx, child, progress) {
        if (progress == null) return child;
        return Container(
          width: width,
          height: height,
          color: _surface,
          child: Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(_cyan.withOpacity(.7)),
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) =>
      fallback ??
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_violet.withOpacity(.4), _cyan.withOpacity(.25)],
              ),
            ),
            child: const Icon(Icons.nights_stay_rounded,
                color: Colors.white54, size: 28),
          ),
    );
  }

  // ── Avatar widget — uses uploaded photo or gradient fallback ──
  Widget _buildAvatar({double size = 46, double iconSize = 26}) {
    Widget fallback = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [_violet, _cyan]),
      ),
      child: Icon(Icons.person, color: Colors.white, size: iconSize),
    );

    Widget child;
    if (_profileImageUrl != null && _profileImageUrl!.isNotEmpty) {
      child = Image.network(
        _profileImageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (_, c, progress) => progress == null
            ? c
            : Container(
          color: _surface,
          child: Center(
            child: SizedBox(
              width: size * .35,
              height: size * .35,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(_cyan.withOpacity(.7)),
              ),
            ),
          ),
        ),
        errorBuilder: (_, __, ___) => fallback,
      );
    } else {
      child = fallback;
    }

    return ClipOval(child: child);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _bgDark,
      drawer: _buildDrawer(),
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
          child: RefreshIndicator(
            color: _cyan,
            backgroundColor: _surface,
            onRefresh: () async {
              await _loadProfilePhoto();
              await _checkUnreadSuggestions();
              if (mounted) setState(() {});
            },
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                SliverToBoxAdapter(child: _buildTopBar()),
                SliverToBoxAdapter(child: _buildHeroCard()),
                SliverToBoxAdapter(child: _buildSectionTitle(
                    'Quick Actions', 'Everything you need, at a glance')),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverGrid(
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1.1,
                    ),
                    delegate: SliverChildListDelegate([
                      _actionCard('Add Sleep', 'Log bedtime & wake-up',
                          Icons.bedtime_rounded, _violet,
                              () => _open(const add_sleep_details())),
                      _actionCard('Sleep History', 'See all your sleep records',
                          Icons.history_rounded, _cyan,
                              () => _open(const view_sleep_details())),
                      _actionCard('Add Activity',
                          'Physical activity & screen time',
                          Icons.directions_run_rounded, _mint,
                              () => _open(const add_activity_details())),
                      _actionCard('Activity Log', 'See your daily activity',
                          Icons.insights_rounded, _amber,
                              () => _open(const view_activity_details())),
                      _actionCard('Send Complaint',
                          'Raise an issue with mentor',
                          Icons.feedback_rounded, _rose,
                              () => _open(const add_complaint())),
                      _actionCard('Replies', 'Mentor responses & tips',
                          Icons.forum_rounded, _violet,
                              () => _open(const view_reply())),

                      // ✅ NEW: Suggestions (with unread dot)
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _actionCard('Suggestions',
                              'Personalised tips from your mentor',
                              Icons.lightbulb_outline_rounded, _amber,
                              _openSuggestions),
                          if (_hasUnreadSuggestions)
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: _amber,
                                  shape: BoxShape.circle,
                                  border:
                                  Border.all(color: _bgDark, width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _amber.withOpacity(.6),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),

                      // ✅ NEW: AI Reports as 8th (keeps grid clean 4×2)
                      _actionCard('AI Reports', 'Fatigue forecast & risk score',
                          Icons.auto_awesome_rounded, _violet,
                              () => _open(const ViewAiFatigueReports())),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(child: _buildSectionTitle(
                    'AI Insights', 'Your fatigue forecast & personalised tips')),
                SliverToBoxAdapter(child: _buildAICard()),
                SliverToBoxAdapter(child: _buildSpotlightCard()),
                SliverToBoxAdapter(child: _buildTipCard()),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── Top bar ─────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 4),
      child: Row(
        children: [
          GestureDetector(
            onTap: _openDrawer,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _cyan.withOpacity(.7), width: 2),
                boxShadow: [
                  BoxShadow(
                      color: _violet.withOpacity(.4),
                      blurRadius: 14,
                      offset: const Offset(0, 6)),
                ],
              ),
              child: _buildAvatar(size: 46, iconSize: 26),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_greeting,
                    style: const TextStyle(
                        color: _textSub,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                const Text('SleepSense',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.3)),
              ],
            ),
          ),
          // ✅ NEW: notification icon with unread badge → opens suggestions
          _notificationBtn(),
          const SizedBox(width: 8),
          _iconBtn(Icons.logout_rounded, _logout, danger: true),
        ],
      ),
    );
  }

  // ── Notification button (opens Suggestions + badge) ──
  Widget _notificationBtn() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _openSuggestions,
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _hasUnreadSuggestions
                      ? _amber.withOpacity(.5)
                      : Colors.white.withOpacity(.1),
                ),
              ),
              child: Icon(
                _hasUnreadSuggestions
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_none_rounded,
                color: _hasUnreadSuggestions
                    ? _amber
                    : Colors.white.withOpacity(.85),
                size: 20,
              ),
            ),
            // ✅ Yellow badge on top-right when unread
            if (_hasUnreadSuggestions)
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _amber,
                    shape: BoxShape.circle,
                    border: Border.all(color: _bgDark, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: _amber.withOpacity(.7),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap, {bool danger = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(.1)),
          ),
          child: Icon(icon,
              color: danger ? _rose : Colors.white.withOpacity(.85),
              size: 20),
        ),
      ),
    );
  }

  // ── Hero card ───────────────────────────────────
  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Positioned.fill(
              child: _netImage(_heroImage, fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _bgDark.withOpacity(.92),
                      _violet.withOpacity(.55),
                      _bgDark.withOpacity(.85),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.nights_stay_rounded,
                          color: _cyan, size: 18),
                      const SizedBox(width: 6),
                      Text("Last night's sleep",
                          style: TextStyle(
                              color: Colors.white.withOpacity(.75),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: .3)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _mint.withOpacity(.18),
                          borderRadius: BorderRadius.circular(20),
                          border:
                          Border.all(color: _mint.withOpacity(.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                    color: _mint, shape: BoxShape.circle)),
                            const SizedBox(width: 6),
                            const Text('Low Risk',
                                style: TextStyle(
                                    color: _mint,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      SizedBox(
                        width: 110,
                        height: 110,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 110,
                              height: 110,
                              child: CircularProgressIndicator(
                                value: 0.82,
                                strokeWidth: 9,
                                backgroundColor:
                                Colors.white.withOpacity(.1),
                                valueColor:
                                const AlwaysStoppedAnimation<Color>(
                                    _cyan),
                                strokeCap: StrokeCap.round,
                              ),
                            ),
                            const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('82',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 30,
                                        fontWeight: FontWeight.w800,
                                        height: 1)),
                                SizedBox(height: 2),
                                Text('/ 100',
                                    style: TextStyle(
                                        color: _textSub,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          children: [
                            _miniStat('Bedtime', '10:45 PM',
                                Icons.bedtime_outlined),
                            const SizedBox(height: 8),
                            _miniStat('Wake up', '6:30 AM',
                                Icons.wb_sunny_outlined),
                            const SizedBox(height: 8),
                            _miniStat('Duration', '7h 45m',
                                Icons.timer_outlined),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.25),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withOpacity(.14)),
      ),
      child: Row(
        children: [
          Icon(icon, color: _cyan, size: 16),
          const SizedBox(width: 8),
          Text(label,
              style: const TextStyle(
                  color: _textSub,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  // ── Section title ───────────────────────────────
  Widget _buildSectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -.3)),
          const SizedBox(height: 3),
          Text(subtitle,
              style: const TextStyle(
                  color: _textSub,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ── Action card ─────────────────────────────────
  Widget _actionCard(String title, String subtitle, IconData icon,
      Color accent, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.05),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withOpacity(.09)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [accent.withOpacity(.9), accent.withOpacity(.55)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: accent.withOpacity(.35),
                        blurRadius: 12,
                        offset: const Offset(0, 6)),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const Spacer(),
              Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.2)),
              const SizedBox(height: 3),
              Text(subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: _textSub,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      height: 1.25)),
            ],
          ),
        ),
      ),
    );
  }

  // ── AI card ─────────────────────────────────────
  Widget _buildAICard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _open(const ViewAiFatigueReports()),
          borderRadius: BorderRadius.circular(20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                Positioned.fill(
                  child: _netImage(_aiImage, fit: BoxFit.cover),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          _violet.withOpacity(.92),
                          _violet.withOpacity(.6),
                          _cyan.withOpacity(.45),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.18),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.white.withOpacity(.3)),
                        ),
                        child: const Icon(Icons.auto_awesome,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('AI Fatigue Reports',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -.2)),
                            const SizedBox(height: 3),
                            Text(
                              'See your ML-predicted risk level, sleep score and personalised tips',
                              style: TextStyle(
                                  color: Colors.white.withOpacity(.85),
                                  fontSize: 12,
                                  height: 1.35,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: Colors.white, size: 14),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Wellness spotlight ──────────────────────────
  Widget _buildSpotlightCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 170,
          child: Stack(
            children: [
              Positioned.fill(
                child: _netImage(_spotlightImage, fit: BoxFit.cover),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        _bgDark.withOpacity(.95),
                        _bgDark.withOpacity(.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: _cyan.withOpacity(.22),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _cyan.withOpacity(.5)),
                      ),
                      child: const Text('WELLNESS SPOTLIGHT',
                          style: TextStyle(
                              color: _cyan,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2)),
                    ),
                    const SizedBox(height: 8),
                    const Text('Consistent sleep beats long sleep',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.2,
                            height: 1.2)),
                    const SizedBox(height: 3),
                    Text(
                      'Same bedtime every night — that is the real secret.',
                      style: TextStyle(
                          color: Colors.white.withOpacity(.75),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Tip card ────────────────────────────────────
  Widget _buildTipCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.04),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(.08)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: SizedBox(
                width: 48,
                height: 48,
                child: _netImage(_tipImage, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Tonight's sleep tip",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(
                    'Avoid screens 30 minutes before bed — it helps your body release melatonin and fall asleep faster.',
                    style: TextStyle(
                        color: Colors.white.withOpacity(.65),
                        fontSize: 12.5,
                        height: 1.45,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom navigation ───────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: _bgDark,
        border: Border(top: BorderSide(color: Colors.white.withOpacity(.08))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(true, Icons.home_rounded, 'Home', () {}),
              _navItem(false, Icons.bedtime_rounded, 'Sleep',
                      () => _open(const view_sleep_details())),
              _navItem(false, Icons.insights_rounded, 'Activity',
                      () => _open(const view_activity_details())),
              _navItem(false, Icons.person_rounded, 'Profile',
                      () => _open(const view_profile())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
      bool active, IconData icon, String label, VoidCallback onTap) {
    final color = active ? _cyan : Colors.white.withOpacity(.5);
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 22, color: color),
                const SizedBox(height: 3),
                Text(label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                      active ? FontWeight.w700 : FontWeight.w500,
                      color: color,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Drawer ──────────────────────────────────────
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: _bgDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header with user avatar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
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
                border: Border(
                    bottom: BorderSide(
                        color: Colors.white.withOpacity(.08))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: _cyan.withOpacity(.8), width: 2),
                      boxShadow: [
                        BoxShadow(
                            color: _violet.withOpacity(.5),
                            blurRadius: 18,
                            offset: const Offset(0, 8)),
                      ],
                    ),
                    child: _buildAvatar(size: 60, iconSize: 30),
                  ),
                  const SizedBox(height: 12),
                  const Text('SleepSense',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -.3)),
                  const SizedBox(height: 3),
                  Text('User Portal',
                      style: TextStyle(
                        color: Colors.white.withOpacity(.6),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                      )),
                ],
              ),
            ),

            // Menu
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 10),
                children: [
                  _drawerItem(Icons.home_rounded, 'Home',
                          () => Navigator.pop(context)),
                  _drawerItem(Icons.person_rounded, 'My Profile',
                          () => _open(const view_profile())),
                  _drawerDivider('Sleep'),
                  _drawerItem(Icons.bedtime_rounded, 'Add Sleep Details',
                          () => _open(const add_sleep_details())),
                  _drawerItem(Icons.history_rounded, 'View Sleep Details',
                          () => _open(const view_sleep_details())),
                  _drawerDivider('Activity'),
                  _drawerItem(Icons.directions_run_rounded, 'Add Activity',
                          () => _open(const add_activity_details())),
                  _drawerItem(Icons.insights_rounded, 'View Activity',
                          () => _open(const view_activity_details())),
                  _drawerDivider('Insights'),
                  _drawerItem(Icons.auto_awesome, 'AI Fatigue Reports',
                          () => _open(const ViewAiFatigueReports())),

                  // ✅ NEW: Suggestions in drawer (with count badge)
                  ListTile(
                    onTap: _openSuggestions,
                    leading: Icon(Icons.lightbulb_outline_rounded,
                        color: Colors.white.withOpacity(.8), size: 22),
                    title: Text('View Suggestions',
                        style: TextStyle(
                            color: Colors.white.withOpacity(.85),
                            fontSize: 14,
                            fontWeight: FontWeight.w600)),
                    trailing: _hasUnreadSuggestions
                        ? Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _amber,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('$_suggestionCount',
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              fontWeight: FontWeight.w800)),
                    )
                        : null,
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    hoverColor: Colors.white.withOpacity(.06),
                  ),

                  _drawerDivider('Support'),
                  _drawerItem(Icons.feedback_rounded, 'Send Complaint',
                          () => _open(const add_complaint())),
                  _drawerItem(Icons.forum_rounded, 'View Replies',
                          () => _open(const view_reply())),
                ],
              ),
            ),

            // Logout
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
              child: Material(
                color: _rose.withOpacity(.1),
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    Navigator.pop(context);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) _logout();
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border:
                      Border.all(color: _rose.withOpacity(.35)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.logout_rounded,
                            color: _rose, size: 20),
                        SizedBox(width: 12),
                        Text('Logout',
                            style: TextStyle(
                                color: _rose,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.white.withOpacity(.8), size: 22),
      title: Text(label,
          style: TextStyle(
              color: Colors.white.withOpacity(.85),
              fontSize: 14,
              fontWeight: FontWeight.w600)),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      hoverColor: Colors.white.withOpacity(.06),
    );
  }

  Widget _drawerDivider(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 6),
      child: Text(label.toUpperCase(),
          style: TextStyle(
            color: Colors.white.withOpacity(.35),
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.6,
          )),
    );
  }
}