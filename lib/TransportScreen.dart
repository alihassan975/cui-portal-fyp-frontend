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
      home: const TransportPlan(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────

class BusStop {
  final String location;
  final String departureTime;
  final String arrivalTime;

  const BusStop({
    required this.location,
    required this.departureTime,
    required this.arrivalTime,
  });
}

class BusRoute {
  final String busNumber;
  final List<BusStop> stops;

  const BusRoute({
    required this.busNumber,
    required this.stops,
  });
}

class CityData {
  final String city;
  final List<BusRoute> routes;

  const CityData({required this.city, required this.routes});
}

// ─────────────────────────────────────────────────────────────────────────────
// TRANSPORT DATA
// ─────────────────────────────────────────────────────────────────────────────

final List<CityData> cityTransportData = [
  CityData(
    city: 'Sahiwal',
    routes: [
      BusRoute(
        busNumber: 'LES-46',
        stops: [
          BusStop(location: 'Jeewan City', departureTime: '7:00 AM', arrivalTime: '7:15 AM'),
          BusStop(location: 'College Chowk', departureTime: '7:20 AM', arrivalTime: '7:35 AM'),
          BusStop(location: 'Faridia Park', departureTime: '7:40 AM', arrivalTime: '7:55 AM'),
          BusStop(location: 'Civil Hospital', departureTime: '8:00 AM', arrivalTime: '8:15 AM'),
          BusStop(location: 'GT Road', departureTime: '8:20 AM', arrivalTime: '8:35 AM'),
          BusStop(location: 'Stadium Road', departureTime: '8:40 AM', arrivalTime: '8:55 AM'),
        ],
      ),
      BusRoute(
        busNumber: 'AFR-27',
        stops: [
          BusStop(location: 'Midhali Road', departureTime: '8:30 AM', arrivalTime: '8:45 AM'),
          BusStop(location: 'Jail Road', departureTime: '8:50 AM', arrivalTime: '9:05 AM'),
          BusStop(location: 'Fateh Sher', departureTime: '9:10 AM', arrivalTime: '9:25 AM'),
          BusStop(location: 'Bypass', departureTime: '9:30 AM', arrivalTime: '9:45 AM'),
          BusStop(location: 'Scheme No. 3', departureTime: '9:50 AM', arrivalTime: '10:05 AM'),
          BusStop(location: 'GT Road', departureTime: '10:10 AM', arrivalTime: '10:25 AM'),
        ],
      ),
      BusRoute(
        busNumber: 'QAD-18',
        stops: [
          BusStop(location: 'Faridia Park', departureTime: '9:00 AM', arrivalTime: '9:10 AM'),
          BusStop(location: 'Stadium Road', departureTime: '9:15 AM', arrivalTime: '9:30 AM'),
          BusStop(location: 'College Chowk', departureTime: '9:35 AM', arrivalTime: '9:50 AM'),
          BusStop(location: 'Civil Hospital', departureTime: '9:55 AM', arrivalTime: '10:10 AM'),
          BusStop(location: 'Jeewan City', departureTime: '10:15 AM', arrivalTime: '10:30 AM'),
          BusStop(location: 'Bypass', departureTime: '10:35 AM', arrivalTime: '10:50 AM'),
        ],
      ),
    ],
  ),
  CityData(
    city: 'Okara',
    routes: [
      BusRoute(
        busNumber: 'KLM-52',
        stops: [
          BusStop(location: 'Model Town', departureTime: '7:30 AM', arrivalTime: '7:45 AM'),
          BusStop(location: 'Railway Station', departureTime: '7:50 AM', arrivalTime: '8:05 AM'),
          BusStop(location: 'Main Bazaar', departureTime: '8:10 AM', arrivalTime: '8:25 AM'),
          BusStop(location: 'Old City Gate', departureTime: '8:30 AM', arrivalTime: '8:45 AM'),
          BusStop(location: 'Industrial Area', departureTime: '8:50 AM', arrivalTime: '9:05 AM'),
          BusStop(location: 'University Road', departureTime: '9:10 AM', arrivalTime: '9:25 AM'),
        ],
      ),
      BusRoute(
        busNumber: 'BWP-31',
        stops: [
          BusStop(location: 'Depalpur Road', departureTime: '6:00 AM', arrivalTime: '6:20 AM'),
          BusStop(location: 'Renala Chowk', departureTime: '6:25 AM', arrivalTime: '6:40 AM'),
          BusStop(location: 'Chungi No. 5', departureTime: '6:45 AM', arrivalTime: '7:00 AM'),
          BusStop(location: 'DC Office', departureTime: '7:05 AM', arrivalTime: '7:20 AM'),
          BusStop(location: 'City Hospital', departureTime: '7:25 AM', arrivalTime: '7:40 AM'),
          BusStop(location: 'Grain Market', departureTime: '7:45 AM', arrivalTime: '8:00 AM'),
        ],
      ),
    ],
  ),
  CityData(
    city: 'Harappa',
    routes: [
      BusRoute(
        busNumber: 'RYK-09',
        stops: [
          BusStop(location: 'Museum Gate', departureTime: '8:00 AM', arrivalTime: '8:12 AM'),
          BusStop(location: 'Excavation Site', departureTime: '8:15 AM', arrivalTime: '8:28 AM'),
          BusStop(location: 'Harappa Bazaar', departureTime: '8:30 AM', arrivalTime: '8:42 AM'),
          BusStop(location: 'Old Town Road', departureTime: '8:45 AM', arrivalTime: '8:58 AM'),
          BusStop(location: 'Railway Crossing', departureTime: '9:00 AM', arrivalTime: '9:12 AM'),
          BusStop(location: 'District Office', departureTime: '9:15 AM', arrivalTime: '9:28 AM'),
        ],
      ),
    ],
  ),
  CityData(
    city: 'Chichawatni',
    routes: [
      BusRoute(
        busNumber: 'DGK-74',
        stops: [
          BusStop(location: 'Sugar Mill Road', departureTime: '7:00 AM', arrivalTime: '7:18 AM'),
          BusStop(location: 'Grain Market', departureTime: '7:20 AM', arrivalTime: '7:35 AM'),
          BusStop(location: 'Central Chowk', departureTime: '7:40 AM', arrivalTime: '7:55 AM'),
          BusStop(location: 'Bypass Road', departureTime: '8:00 AM', arrivalTime: '8:15 AM'),
          BusStop(location: 'City Park', departureTime: '8:20 AM', arrivalTime: '8:35 AM'),
          BusStop(location: 'Hospital Road', departureTime: '8:40 AM', arrivalTime: '8:55 AM'),
        ],
      ),
      BusRoute(
        busNumber: 'MZG-63',
        stops: [
          BusStop(location: 'Model Colony', departureTime: '9:00 AM', arrivalTime: '9:15 AM'),
          BusStop(location: 'High School Road', departureTime: '9:20 AM', arrivalTime: '9:35 AM'),
          BusStop(location: 'Ravi Colony', departureTime: '9:40 AM', arrivalTime: '9:55 AM'),
          BusStop(location: 'Central Chowk', departureTime: '10:00 AM', arrivalTime: '10:15 AM'),
          BusStop(location: 'Airport Road', departureTime: '10:20 AM', arrivalTime: '10:35 AM'),
          BusStop(location: 'Sugar Mill Road', departureTime: '10:40 AM', arrivalTime: '10:55 AM'),
        ],
      ),
    ],
  ),
  CityData(
    city: 'Renala Khurd',
    routes: [
      BusRoute(
        busNumber: 'SKT-85',
        stops: [
          BusStop(location: 'Main Chowk', departureTime: '6:30 AM', arrivalTime: '6:45 AM'),
          BusStop(location: 'Canal Road', departureTime: '6:50 AM', arrivalTime: '7:05 AM'),
          BusStop(location: 'Mandi Area', departureTime: '7:10 AM', arrivalTime: '7:25 AM'),
          BusStop(location: 'Grid Station', departureTime: '7:30 AM', arrivalTime: '7:45 AM'),
          BusStop(location: 'Tehsil Office', departureTime: '7:50 AM', arrivalTime: '8:05 AM'),
          BusStop(location: 'Bus Terminal', departureTime: '8:10 AM', arrivalTime: '8:25 AM'),
        ],
      ),
    ],
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// MAIN TRANSPORT SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class TransportPlan extends StatefulWidget {
  const TransportPlan({super.key});

  @override
  State< TransportPlan> createState() => _TransportScreenState();
}

class _TransportScreenState extends State< TransportPlan>
    with SingleTickerProviderStateMixin {
  String _selectedCity = 'Sahiwal';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  List<BusRoute> get _currentRoutes =>
      cityTransportData.firstWhere((c) => c.city == _selectedCity).routes;

  List<BusRoute> get _filteredRoutes {
    if (_searchQuery.isEmpty) return _currentRoutes;
    final q = _searchQuery.toLowerCase();
    return _currentRoutes.where((bus) {
      if (bus.busNumber.toLowerCase().contains(q)) return true;
      return bus.stops.any((s) => s.location.toLowerCase().contains(q));
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeAnim =
        CurvedAnimation(parent: _animController, curve: Curves.easeInOut);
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

  @override
  void dispose() {
    _animController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRoutes;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2FA),
      body: Column(
        children: [
          _TransportHeader(totalBuses: _currentRoutes.length),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: _CityDropdown(
              selectedCity: _selectedCity,
              cities: cityTransportData.map((c) => c.city).toList(),
              onChanged: _onCityChanged,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
            child: _SearchBar(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              hint: 'Search by route or bus number',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${filtered.length} bus${filtered.length == 1 ? '' : 'es'} found',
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
              child: filtered.isEmpty
                  ? const _EmptyState()
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                physics: const BouncingScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) => _BusCard(
                  route: filtered[index],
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
// HEADER
// ─────────────────────────────────────────────────────────────────────────────

class _TransportHeader extends StatelessWidget {
  final int totalBuses;
  const _TransportHeader({required this.totalBuses});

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
                    child: Text(
                      '$totalBuses Buses',
                      style: const TextStyle(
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
                      Icons.directions_bus_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Transport Schedule',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'City bus routes & timings',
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
// CITY DROPDOWN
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
          hint: Row(
            children: [
              const Icon(Icons.location_city_rounded,
                  color: Color(0xFF3D5AF1), size: 20),
              const SizedBox(width: 10),
              Text(
                'Select City',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          selectedItemBuilder: (context) => cities
              .map(
                (c) => Row(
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
            ),
          )
              .toList(),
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
                        fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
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
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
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
// BUS CARD
// ─────────────────────────────────────────────────────────────────────────────

class _BusCard extends StatefulWidget {
  final BusRoute route;
  final String searchQuery;

  const _BusCard({required this.route, required this.searchQuery});

  @override
  State<_BusCard> createState() => _BusCardState();
}

class _BusCardState extends State<_BusCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _tapController;
  late Animation<double> _scaleAnim;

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
    _scaleAnim = _tapController;
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  List<BusStop> get _visibleStops {
    if (widget.searchQuery.isEmpty) return widget.route.stops;
    final q = widget.searchQuery.toLowerCase();
    if (widget.route.busNumber.toLowerCase().contains(q)) {
      return widget.route.stops;
    }
    return widget.route.stops
        .where((s) => s.location.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final stops = _visibleStops;

    return ScaleTransition(
      scale: _scaleAnim,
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
                // ── Bus header bar ──────────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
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
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.directions_bus_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Bus number only — no subtitle beneath
                      Expanded(
                        child: Text(
                          widget.route.busNumber,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${stops.length} stops',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Routes label ────────────────────────────────────────────
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      Icon(Icons.route_rounded,
                          size: 14, color: Color(0xFF5B6CB2)),
                      SizedBox(width: 6),
                      Text(
                        'Routes & Timings',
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

                // ── Stops grid ──────────────────────────────────────────────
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
                      childAspectRatio: 1.45,
                    ),
                    itemCount: stops.length,
                    itemBuilder: (context, i) => _StopTile(stop: stops[i]),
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
// STOP TILE
// ─────────────────────────────────────────────────────────────────────────────

class _StopTile extends StatelessWidget {
  final BusStop stop;
  const _StopTile({required this.stop});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Location name
          Row(
            children: [
              const Icon(Icons.location_on_rounded,
                  size: 11, color: Color(0xFF3D5AF1)),
              const SizedBox(width: 2),
              Expanded(
                child: Text(
                  stop.location,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2152),
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Departure time — boosted to Color(0xFF3D4F7C) for clear visibility
          Row(
            children: [
              const Icon(Icons.access_time_rounded,
                  size: 10, color: Color(0xFF3D4F7C)),
              const SizedBox(width: 2),
              Expanded(
                child: Text(
                  stop.departureTime,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF3D4F7C), // ← was 0xFF5B6CB2, now darker
                    fontWeight: FontWeight.w600, // ← was w500, now bolder
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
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
            child: const Icon(
              Icons.directions_bus_rounded,
              color: Color(0xFF3D5AF1),
              size: 36,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No buses found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2152),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different route or bus number',
            style: TextStyle(fontSize: 13, color: Color(0xFF7A85A3)),
          ),
        ],
      ),
    );
  }
}