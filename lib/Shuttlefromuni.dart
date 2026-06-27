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
      home: const ShuttleTrackingScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────

class DaySchedule {
  final String day;
  final String shortDay;
  final String? departureTime;

  const DaySchedule({
    required this.day,
    required this.shortDay,
    this.departureTime,
  });
}

class ShuttleBus {
  final String busNumber;
  final List<String> stops;
  final List<DaySchedule> schedule;

  const ShuttleBus({
    required this.busNumber,
    required this.stops,
    required this.schedule,
  });

  String? departureForDay(String shortDay) {
    try {
      return schedule.firstWhere((s) => s.shortDay == shortDay).departureTime;
    } catch (_) {
      return null;
    }
  }
}

class CityShuttleData {
  final String city;
  final List<ShuttleBus> buses;

  const CityShuttleData({required this.city, required this.buses});
}

// ─────────────────────────────────────────────────────────────────────────────
// SHUTTLE DATA
// ─────────────────────────────────────────────────────────────────────────────

final List<CityShuttleData> cityShuttleData = [
  CityShuttleData(
    city: 'Sahiwal',
    buses: [
      ShuttleBus(
        busNumber: 'Bus #1',
        stops: ['Midhali Road', 'Jeewan City', 'Jail Road', 'College Chowk', 'GT Road', 'Farid Town'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '7:30 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '8:00 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '7:45 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '8:15 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '7:30 AM'),
        ],
      ),
      ShuttleBus(
        busNumber: 'Bus #2',
        stops: ['Stadium Road', 'Faridia Park', 'Civil Hospital', 'Bypass', 'Scheme No. 3', 'GT Road'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '9:00 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '9:30 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '9:00 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '9:15 AM'),
        ],
      ),
    ],
  ),
  CityShuttleData(
    city: 'Okara',
    buses: [
      ShuttleBus(
        busNumber: 'Bus #1',
        stops: ['Depalpur Road', 'Satellite Town', 'Main Bazaar', 'Railway Station', 'DC Office', 'University Road'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '7:00 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '7:30 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '7:15 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '7:00 AM'),
        ],
      ),
      ShuttleBus(
        busNumber: 'Bus #2',
        stops: ['Renala Chowk', 'Chungi No. 5', 'City Hospital', 'Grain Market', 'Industrial Area'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '10:00 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '10:30 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '10:00 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '10:15 AM'),
        ],
      ),
    ],
  ),
  CityShuttleData(
    city: 'Renala Khurd',
    buses: [
      ShuttleBus(
        busNumber: 'Bus #1',
        stops: ['Railway Road', 'Housing Colony', 'Main Chowk', 'Canal Road', 'Grid Station', 'Bus Terminal'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '6:30 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '7:00 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '6:45 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '6:30 AM'),
        ],
      ),
    ],
  ),
  CityShuttleData(
    city: 'Harappa',
    buses: [
      ShuttleBus(
        busNumber: 'Bus #1',
        stops: ['Harappa Station', 'Museum Road', 'Excavation Site', 'Old Town Road', 'District Office'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '8:00 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '8:30 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '8:00 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '8:15 AM'),
        ],
      ),
    ],
  ),
  CityShuttleData(
    city: 'Chichawatni',
    buses: [
      ShuttleBus(
        busNumber: 'Bus #1',
        stops: ['Tufail Shaheed Road', 'Bypass Chowk', 'Central Chowk', 'Sugar Mill Road', 'Hospital Road'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon', departureTime: '7:15 AM'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '7:45 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '7:30 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '7:15 AM'),
        ],
      ),
      ShuttleBus(
        busNumber: 'Bus #2',
        stops: ['Model Colony', 'High School Road', 'Ravi Colony', 'Airport Road', 'Grain Market'],
        schedule: [
          const DaySchedule(day: 'Monday', shortDay: 'mon'),
          const DaySchedule(day: 'Tuesday', shortDay: 'tue', departureTime: '11:00 AM'),
          const DaySchedule(day: 'Wednesday', shortDay: 'wed', departureTime: '11:30 AM'),
          const DaySchedule(day: 'Thursday', shortDay: 'thu', departureTime: '11:00 AM'),
          const DaySchedule(day: 'Friday', shortDay: 'fri', departureTime: '11:15 AM'),
        ],
      ),
    ],
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// SHUTTLE TRACKING SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class ShuttleTrackingScreen extends StatefulWidget {
  const ShuttleTrackingScreen({super.key});

  @override
  State<ShuttleTrackingScreen> createState() => _ShuttleTrackingScreenState();
}

class _ShuttleTrackingScreenState extends State<ShuttleTrackingScreen>
    with SingleTickerProviderStateMixin {
  String _selectedCity = 'Sahiwal';
  String _selectedDay = 'mon';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  static const List<Map<String, String>> _days = [
    {'short': 'mon', 'label': 'mon'},
    {'short': 'tue', 'label': 'tue'},
    {'short': 'wed', 'label': 'wed'},
    {'short': 'thu', 'label': 'thu'},
    {'short': 'fri', 'label': 'fri'},
  ];

  List<ShuttleBus> get _currentBuses =>
      cityShuttleData.firstWhere((c) => c.city == _selectedCity).buses;

  List<ShuttleBus> get _filteredBuses {
    if (_searchQuery.isEmpty) return _currentBuses;
    final q = _searchQuery.toLowerCase();
    return _currentBuses.where((bus) {
      if (bus.busNumber.toLowerCase().contains(q)) return true;
      return bus.stops.any((s) => s.toLowerCase().contains(q));
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(
        parent: _animController, curve: Curves.easeInOut);
    _animController.forward();
  }

  void _onCityChanged(String city) {
    _animController.reverse().then((_) {
      setState(() {
        _selectedCity = city;
        _searchQuery = '';
        _searchController.clear();
      });
      _animController.forward();
    });
  }

  void _onDayChanged(String day) {
    _animController.reverse().then((_) {
      setState(() => _selectedDay = day);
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
    final filtered = _filteredBuses;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2FA),
      body: Column(
        children: [
          // ── Blue Header (title only, no dropdown) ─────────────────────────
          const _ShuttleHeader(),

          // ── WHITE SECTION: City → Days → Search → Results → List ──────────

          // 1. Select City Dropdown  ← FIRST in white area
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: _CityDropdown(
              selectedCity: _selectedCity,
              cities: cityShuttleData.map((c) => c.city).toList(),
              onChanged: _onCityChanged,
            ),
          ),

          // 2. Day Selector  ← SECOND
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: _DaySelector(
              days: _days,
              selectedDay: _selectedDay,
              onDaySelected: _onDayChanged,
            ),
          ),

          // 3. Search Bar  ← THIRD
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: _SearchBar(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              hint: 'Search bus or stop…',
            ),
          ),

          // 4. Results count
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 2),
            child: Row(
              children: [
                Text(
                  '${filtered.length} shuttle${filtered.length == 1 ? '' : 's'} available',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A85A3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // 5. Bus Cards list
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: filtered.isEmpty
                  ? const _EmptyState()
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
                physics: const BouncingScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 18),
                itemBuilder: (_, i) => _ShuttleCard(
                  bus: filtered[i],
                  selectedDay: _selectedDay,
                  searchQuery: _searchQuery,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HEADER — blue gradient, title only, NO city dropdown
// ─────────────────────────────────────────────────────────────────────────────

class _ShuttleHeader extends StatelessWidget {
  const _ShuttleHeader();

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: topPadding + 12,
        bottom: 26,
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
          // Decorative circles
          Positioned(
            right: -20,
            top: -10,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            right: 35,
            top: 28,
            child: Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button & badge row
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
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.airport_shuttle_rounded,
                            color: Colors.white, size: 14),
                        SizedBox(width: 6),
                        Text(
                          'Shuttle Tracker',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Icon + title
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
                      Icons.airport_shuttle_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shuttle Schedule',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Live routes & departure times',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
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
// CITY DROPDOWN — white card style (matches transport screen)
// ─────────────────────────────────────────────────────────────────────────────

class _CityDropdown extends StatelessWidget {
  final String selectedCity;
  final List<String> cities;
  final ValueChanged<String> onChanged;

  const _CityDropdown({
    required this.selectedCity,
    required this.cities,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCity,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF3D5AF1),
            size: 24,
          ),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A2152),
            fontFamily: 'Roboto',
          ),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(16),
          selectedItemBuilder: (context) => cities.map((c) => Row(
            children: [
              const Icon(Icons.location_city_rounded,
                  color: Color(0xFF3D5AF1), size: 20),
              const SizedBox(width: 10),
              Text(
                c,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A2152),
                ),
              ),
            ],
          )).toList(),
          items: cities.map((city) {
            final isSelected = city == selectedCity;
            return DropdownMenuItem<String>(
              value: city,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE8EAFD)
                            : const Color(0xFFF0F2FA),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.location_on_rounded,
                        size: 16,
                        color: isSelected
                            ? const Color(0xFF3D5AF1)
                            : const Color(0xFF7A85A3),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      city,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? const Color(0xFF3D5AF1)
                            : const Color(0xFF1A2152),
                      ),
                    ),
                    if (isSelected) ...[
                      const Spacer(),
                      const Icon(Icons.check_rounded,
                          color: Color(0xFF3D5AF1), size: 18),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (v) { if (v != null) onChanged(v); },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DAY SELECTOR
// ─────────────────────────────────────────────────────────────────────────────

class _DaySelector extends StatelessWidget {
  final List<Map<String, String>> days;
  final String selectedDay;
  final ValueChanged<String> onDaySelected;

  const _DaySelector({
    required this.days,
    required this.selectedDay,
    required this.onDaySelected,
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: days.map((d) {
          final isSelected = d['short'] == selectedDay;
          return Expanded(
            child: GestureDetector(
              onTap: () => onDaySelected(d['short']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF3D5AF1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  d['label']!,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF7A85A3),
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
        style: const TextStyle(fontSize: 14, color: Color(0xFF1A2152)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
          const TextStyle(color: Color(0xFFADB5CC), fontSize: 14),
          prefixIcon: const Icon(Icons.search_rounded,
              color: Color(0xFF3D5AF1), size: 22),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
            onTap: () {
              controller.clear();
              onChanged('');
            },
            child: const Icon(Icons.close_rounded,
                color: Color(0xFFADB5CC), size: 20),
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
// SHUTTLE CARD
// ─────────────────────────────────────────────────────────────────────────────

class _ShuttleCard extends StatefulWidget {
  final ShuttleBus bus;
  final String selectedDay;
  final String searchQuery;

  const _ShuttleCard({
    required this.bus,
    required this.selectedDay,
    required this.searchQuery,
  });

  @override
  State<_ShuttleCard> createState() => _ShuttleCardState();
}

class _ShuttleCardState extends State<_ShuttleCard>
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

  List<String> get _visibleStops {
    if (widget.searchQuery.isEmpty) return widget.bus.stops;
    final q = widget.searchQuery.toLowerCase();
    if (widget.bus.busNumber.toLowerCase().contains(q)) return widget.bus.stops;
    return widget.bus.stops
        .where((s) => s.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final departureTime = widget.bus.departureForDay(widget.selectedDay);
    final hasShuttle = departureTime != null;
    final stops = _visibleStops;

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
                color: const Color(0xFF3D5AF1).withOpacity(0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Card Header: bus number + departure badge ───────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF3D5AF1), Color(0xFF5B73F5)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(Icons.airport_shuttle_rounded,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      // Bus number only — no route tag / bus name
                      Expanded(
                        child: Text(
                          widget.bus.busNumber,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      // Departure time badge in header
                     
                    ],
                  ),
                ),

                // ── No Shuttle Banner ────────────────────────────────────────
                if (!hasShuttle) ...[
                  const _NoShuttleBanner(),
                ] else ...[
                  // ── Departure time row (inside white card body) ─────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F7FF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF3D5AF1).withOpacity(0.12),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8EAFD),
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: const Icon(
                              Icons.schedule_rounded,
                              color: Color(0xFF3D5AF1),
                              size: 17,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Departure Time',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF7A85A3),
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                departureTime,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF3D5AF1),
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ── Routes label ────────────────────────────────────────────
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 10, 16, 8),
                    child: Row(
                      children: [
                        Icon(Icons.route_rounded,
                            size: 14, color: Color(0xFF5B6CB2)),
                        SizedBox(width: 6),
                        Text(
                          'Routes & Stops',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                            color: Color(0xFF5B6CB2),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── Stops Grid ──────────────────────────────────────────────
                  Container(
                    margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F6FE),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF3D5AF1).withOpacity(0.08),
                      ),
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.8,
                      ),
                      itemCount: stops.length,
                      itemBuilder: (_, i) => _StopChip(stop: stops[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// NO SHUTTLE BANNER
// ─────────────────────────────────────────────────────────────────────────────

class _NoShuttleBanner extends StatelessWidget {
  const _NoShuttleBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3F3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFFCDD2)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEBEE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.do_not_disturb_on_rounded,
                color: Color(0xFFE57373), size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No shuttle available today',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFC62828),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Check another day for departure times.',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFFE57373),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STOP CHIP
// ─────────────────────────────────────────────────────────────────────────────

class _StopChip extends StatelessWidget {
  final String stop;
  const _StopChip({required this.stop});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(Icons.location_on_rounded,
                size: 10, color: Color(0xFF3D5AF1)),
          ),
          const SizedBox(width: 3),
          Expanded(
            child: Text(
              stop,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2152),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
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
            child: const Icon(Icons.airport_shuttle_rounded,
                color: Color(0xFF3D5AF1), size: 36),
          ),
          const SizedBox(height: 16),
          const Text(
            'No shuttles found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2152),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different city or search term',
            style: TextStyle(fontSize: 13, color: Color(0xFF7A85A3)),
          ),
        ],
      ),
    );
  }
}