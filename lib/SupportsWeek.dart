import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const SportsWeekScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────

class SportEvent {
  final String title;
  final String time;
  final String location;
  final String day;
  final Color accentColor;

  const SportEvent({
    required this.title,
    required this.time,
    required this.location,
    required this.day,
    required this.accentColor,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// ACCENT COLORS
// ─────────────────────────────────────────────────────────────────────────────

const Color _blue   = Color(0xFF3D5AF1);
const Color _green  = Color(0xFF2E7D32);
const Color _red    = Color(0xFFC62828);
const Color _purple = Color(0xFF6A1B9A);
const Color _teal   = Color(0xFF00838F);
const Color _orange = Color(0xFFE65100);
const Color _indigo = Color(0xFF283593);
const Color _brown  = Color(0xFF4E342E);
const Color _pink   = Color(0xFFAD1457);
const Color _cyan   = Color(0xFF00838F);

// ─────────────────────────────────────────────────────────────────────────────
// EVENTS DATA  (10+ events per day, realistic names + times + venues)
// ─────────────────────────────────────────────────────────────────────────────

const List<String> weekDays = ['mon', 'tue', 'wed', 'thu', 'fri'];

final List<SportEvent> allEvents = [
  // ── MONDAY ──────────────────────────────────────────────────────────────
  SportEvent(title: 'Cricket Match',        time: '7:30 AM',  location: 'Sports Ground - Main Pitch',          day: 'mon', accentColor: _blue),
  SportEvent(title: 'Table Tennis',         time: '9:00 AM',  location: 'Sports Hall - 1st Floor',             day: 'mon', accentColor: _green),
  SportEvent(title: 'Badminton',            time: '10:00 AM', location: 'B Block - Indoor Hall',               day: 'mon', accentColor: _red),
  SportEvent(title: 'Chess Tournament',     time: '11:00 AM', location: 'D Block - Room 204',                  day: 'mon', accentColor: _brown),
  SportEvent(title: 'Drama Performance',    time: '12:00 PM', location: 'Auditorium - 2nd Floor',              day: 'mon', accentColor: _purple),
  SportEvent(title: 'Quiz Competition',     time: '1:00 PM',  location: 'E Block - Lecture Hall 3',            day: 'mon', accentColor: _teal),
  SportEvent(title: 'Art Competition',      time: '2:00 PM',  location: 'C Block - Art Room 1st Floor',        day: 'mon', accentColor: _pink),
  SportEvent(title: 'Tug of War',           time: '3:00 PM',  location: 'Main Ground - West Side',             day: 'mon', accentColor: _orange),
  SportEvent(title: 'Singing Competition',  time: '4:00 PM',  location: 'Auditorium - Main Stage',             day: 'mon', accentColor: _indigo),
  SportEvent(title: 'Coding Competition',   time: '5:00 PM',  location: 'Computer Lab 2 - 3rd Floor',          day: 'mon', accentColor: _cyan),
  SportEvent(title: 'Robotics Show',        time: '5:30 PM',  location: 'Engineering Block - Lab 5',           day: 'mon', accentColor: _green),

  // ── TUESDAY ──────────────────────────────────────────────────────────────
  SportEvent(title: 'Football',             time: '7:30 AM',  location: 'C Block - Main Ground',               day: 'tue', accentColor: _blue),
  SportEvent(title: 'Volleyball',           time: '8:30 AM',  location: 'E Block - Open Court',                day: 'tue', accentColor: _teal),
  SportEvent(title: 'Debate Competition',   time: '10:00 AM', location: 'Auditorium - Hall B',                 day: 'tue', accentColor: _purple),
  SportEvent(title: 'Gaming Tournament',    time: '11:00 AM', location: 'Computer Lab 1 - 2nd Floor',          day: 'tue', accentColor: _indigo),
  SportEvent(title: 'Tug of War',           time: '12:00 PM', location: 'Main Lawn - East Side',               day: 'tue', accentColor: _orange),
  SportEvent(title: 'Cricket Match',        time: '1:00 PM',  location: 'Sports Ground - Pitch B',             day: 'tue', accentColor: _blue),
  SportEvent(title: 'Singing Competition',  time: '2:00 PM',  location: 'Auditorium - Main Stage',             day: 'tue', accentColor: _pink),
  SportEvent(title: 'Robotics Show',        time: '3:00 PM',  location: 'Engineering Block - Lab 5',           day: 'tue', accentColor: _green),
  SportEvent(title: 'Art Competition',      time: '4:00 PM',  location: 'C Block - Art Room 2nd Floor',        day: 'tue', accentColor: _brown),
  SportEvent(title: 'Quiz Competition',     time: '4:30 PM',  location: 'F Block - Room 101',                  day: 'tue', accentColor: _teal),
  SportEvent(title: 'Badminton Finals',     time: '5:00 PM',  location: 'B Block - Indoor Hall',               day: 'tue', accentColor: _red),

  // ── WEDNESDAY ────────────────────────────────────────────────────────────
  SportEvent(title: 'Calligraphy',          time: '8:00 AM',  location: 'C Block - Painting Room 2nd Floor',   day: 'wed', accentColor: _blue),
  SportEvent(title: 'Wanjhu',              time: '9:00 AM',  location: 'C Block - Ground',                    day: 'wed', accentColor: _red),
  SportEvent(title: 'Relay Race',           time: '10:00 AM', location: 'Athletics Track - West Wing',         day: 'wed', accentColor: _green),
  SportEvent(title: 'Drama Performance',    time: '11:00 AM', location: 'Auditorium - 2nd Floor',              day: 'wed', accentColor: _purple),
  SportEvent(title: 'Chess Tournament',     time: '12:00 PM', location: 'D Block - Room 204',                  day: 'wed', accentColor: _brown),
  SportEvent(title: 'Table Tennis',         time: '1:00 PM',  location: 'Sports Hall - 1st Floor',             day: 'wed', accentColor: _teal),
  SportEvent(title: 'Coding Competition',   time: '2:00 PM',  location: 'Computer Lab 2 - 3rd Floor',          day: 'wed', accentColor: _indigo),
  SportEvent(title: 'Football',             time: '3:00 PM',  location: 'Main Ground - South Side',            day: 'wed', accentColor: _blue),
  SportEvent(title: 'Debate Competition',   time: '4:00 PM',  location: 'Auditorium - Hall A',                 day: 'wed', accentColor: _orange),
  SportEvent(title: 'Singing Competition',  time: '4:30 PM',  location: 'Auditorium - Main Stage',             day: 'wed', accentColor: _pink),
  SportEvent(title: 'Gaming Tournament',    time: '5:00 PM',  location: 'Computer Lab 1 - 2nd Floor',          day: 'wed', accentColor: _cyan),

  // ── THURSDAY ─────────────────────────────────────────────────────────────
  SportEvent(title: 'Volleyball',           time: '8:00 AM',  location: 'E Block - Open Court',                day: 'thu', accentColor: _teal),
  SportEvent(title: 'Swimming',             time: '9:00 AM',  location: 'Aquatic Centre - Pool A',             day: 'thu', accentColor: _blue),
  SportEvent(title: 'Long Jump',            time: '10:00 AM', location: 'Athletics Track - Field Zone',        day: 'thu', accentColor: _green),
  SportEvent(title: 'Robotics Show',        time: '11:00 AM', location: 'Engineering Block - Demo Hall',       day: 'thu', accentColor: _indigo),
  SportEvent(title: 'Tug of War',           time: '12:00 PM', location: 'Main Lawn - West Side',               day: 'thu', accentColor: _orange),
  SportEvent(title: 'Quiz Competition',     time: '1:00 PM',  location: 'E Block - Lecture Hall 2',            day: 'thu', accentColor: _purple),
  SportEvent(title: 'Art Competition',      time: '2:00 PM',  location: 'C Block - Art Room',                  day: 'thu', accentColor: _pink),
  SportEvent(title: 'Badminton',            time: '3:00 PM',  location: 'B Block - Indoor Hall',               day: 'thu', accentColor: _red),
  SportEvent(title: 'Coding Competition',   time: '4:00 PM',  location: 'Computer Lab 3 - 3rd Floor',          day: 'thu', accentColor: _cyan),
  SportEvent(title: 'Cricket Match',        time: '4:30 PM',  location: 'Sports Ground - Pitch C',             day: 'thu', accentColor: _blue),
  SportEvent(title: 'Drama Performance',    time: '5:00 PM',  location: 'Auditorium - Main Hall',              day: 'thu', accentColor: _brown),

  // ── FRIDAY ───────────────────────────────────────────────────────────────
  SportEvent(title: 'Basketball',           time: '8:00 AM',  location: 'Sports Complex - Court 1',            day: 'fri', accentColor: _orange),
  SportEvent(title: 'Football Finals',      time: '9:00 AM',  location: 'C Block - Main Ground',               day: 'fri', accentColor: _blue),
  SportEvent(title: 'Chess Finals',         time: '10:00 AM', location: 'D Block - Room 204',                  day: 'fri', accentColor: _brown),
  SportEvent(title: 'Debate Finals',        time: '11:00 AM', location: 'Auditorium - Hall A',                 day: 'fri', accentColor: _purple),
  SportEvent(title: 'Gaming Tournament',    time: '12:00 PM', location: 'Computer Lab 1 - 2nd Floor',          day: 'fri', accentColor: _indigo),
  SportEvent(title: 'Singing Finals',       time: '1:00 PM',  location: 'Auditorium - Main Stage',             day: 'fri', accentColor: _pink),
  SportEvent(title: 'Relay Race Finals',    time: '2:00 PM',  location: 'Athletics Track',                     day: 'fri', accentColor: _green),
  SportEvent(title: 'Robotics Finals',      time: '3:00 PM',  location: 'Engineering Block - Main Lab',        day: 'fri', accentColor: _teal),
  SportEvent(title: 'Art Exhibition',       time: '3:30 PM',  location: 'C Block - Gallery Hall',              day: 'fri', accentColor: _pink),
  SportEvent(title: 'Prize Distribution',   time: '4:00 PM',  location: 'Main Auditorium - Hall A',            day: 'fri', accentColor: _red),
  SportEvent(title: 'Closing Ceremony',     time: '5:00 PM',  location: 'University Main Ground',              day: 'fri', accentColor: _cyan),
];

// ─────────────────────────────────────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class SportsWeekScreen extends StatefulWidget {
  const SportsWeekScreen({super.key});

  @override
  State<SportsWeekScreen> createState() => _SportsWeekScreenState();
}

class _SportsWeekScreenState extends State<SportsWeekScreen>
    with SingleTickerProviderStateMixin {
  String _selectedDay = 'wed';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  List<SportEvent> get _filteredEvents {
    final dayEvents = allEvents.where((e) => e.day == _selectedDay).toList();
    if (_searchQuery.isEmpty) return dayEvents;
    final q = _searchQuery.toLowerCase();
    return dayEvents
        .where((e) =>
    e.title.toLowerCase().contains(q) ||
        e.location.toLowerCase().contains(q) ||
        e.time.toLowerCase().contains(q))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnim =
        CurvedAnimation(parent: _animController, curve: Curves.easeInOut);
    _animController.forward();
  }

  void _onDaySelected(String day) {
    if (day == _selectedDay) return;
    _animController.reverse().then((_) {
      setState(() {
        _selectedDay = day;
        _searchQuery = '';
        _searchController.clear();
      });
      _animController.forward();
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final events = _filteredEvents;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2FA),
      body: Column(
        children: [
          _SportsHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: _DaySelector(
              selectedDay: _selectedDay,
              days: weekDays,
              onDaySelected: _onDaySelected,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
            child: _SearchBar(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              hint: 'Search by location, game, or time',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${events.length} event${events.length == 1 ? '' : 's'} found',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A85A3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: events.isEmpty
                  ? const _EmptyState()
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                physics: const BouncingScrollPhysics(),
                itemCount: events.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, i) =>
                    _EventCard(event: events[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────────────────────────────────────

class _SportsHeader extends StatelessWidget {
  const _SportsHeader();

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: topPadding + 12,
        bottom: 28,
        left: 16,
        right: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3D5AF1), Color(0xFF5B73F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -20,
            top: -10,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            right: 30,
            top: 30,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.20),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Fall 2026',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.20),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.emoji_events_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sports Week',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Events, timings & venues',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DAY SELECTOR
// ─────────────────────────────────────────────────────────────────────────────

class _DaySelector extends StatelessWidget {
  final String selectedDay;
  final List<String> days;
  final ValueChanged<String> onDaySelected;

  const _DaySelector({
    required this.selectedDay,
    required this.days,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3D5AF1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3D5AF1).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: days.map((day) {
          final isSelected = day == selectedDay;
          return GestureDetector(
            onTap: () => onDaySelected(day),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              width: 52,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF3D5AF1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: isSelected
                    ? null
                    : Border.all(
                  color: const Color(0xFFD0D5E8),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  day,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF5B6CB2),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SEARCH BAR
// ─────────────────────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String hint;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF1A2152),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFFADB5CC),
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF3D5AF1),
            size: 22,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
            onTap: () {
              controller.clear();
              onChanged('');
            },
            child: const Icon(
              Icons.close_rounded,
              color: Color(0xFFADB5CC),
              size: 20,
            ),
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EVENT CARD
// ─────────────────────────────────────────────────────────────────────────────

class _EventCard extends StatefulWidget {
  final SportEvent event;
  const _EventCard({required this.event});

  @override
  State<_EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<_EventCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _tapController;

  @override
  void initState() {
    super.initState();
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Time icon and location icon pill bg both use the card's own accent color
    final Color accent = widget.event.accentColor;
    final Color iconBg = accent.withOpacity(0.10);

    return ScaleTransition(
      scale: _tapController,
      child: GestureDetector(
        onTapDown: (_) => _tapController.reverse(),
        onTapUp: (_) => _tapController.forward(),
        onTapCancel: () => _tapController.forward(),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: accent.withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              children: [
                // ── Gradient top bar ────────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [accent, accent.withOpacity(0.80)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.sports_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.event.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Details section ─────────────────────────────────────────
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F6FE),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: accent.withOpacity(0.10),
                    ),
                  ),
                  child: Column(
                    children: [
                      // ── Time row (icon color = accent color) ───────────
                      Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: iconBg,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Icon(
                              Icons.access_time_rounded,
                              size: 16,
                              color: accent, // ← matches header color
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            widget.event.time,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: accent, // ← matches header color
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // ── Location row ────────────────────────────────────
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9500).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: const Icon(
                              Icons.location_on_rounded,
                              size: 16,
                              color: Color(0xFFFF9500),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                widget.event.location,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF3D5368),
                                  height: 1.4,
                                ),
                              ),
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
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EMPTY STATE
// ─────────────────────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EAFD),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.sports_rounded,
              color: Color(0xFF3D5AF1),
              size: 36,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No events found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2152),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different search or day',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF7A85A3),
            ),
          ),
        ],
      ),
    );
  }
}