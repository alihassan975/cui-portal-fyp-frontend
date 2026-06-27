import 'package:flutter/material.dart';
import 'package:untitled2/shuttleFromUniToUni.dart';

void main() {
  runApp(const ShuttleApp());
}

class ShuttleApp extends StatelessWidget {
  const ShuttleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shuttle Schedule',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEEF0F7),
      ),
      home: const ShuttleScheduleScreen(),
    );
  }
}

// ─────────────────────────────────────────
// SHUTTLE OPTION MODEL
// ─────────────────────────────────────────

class ShuttleOption {
  final String label;
  final IconData icon;
  final Color accentColor;
  final Color gradientStart;
  final Color gradientEnd;
  final VoidCallback? onTap;

  const ShuttleOption({
    required this.label,
    required this.icon,
    required this.accentColor,
    required this.gradientStart,
    required this.gradientEnd,
    this.onTap,
  });
}

// ─────────────────────────────────────────
// SHUTTLE SCHEDULE SCREEN
// ─────────────────────────────────────────

class ShuttleScheduleScreen extends StatelessWidget {
  const ShuttleScheduleScreen({super.key});

  static const List<ShuttleOption> _options = [
    ShuttleOption(
      label: 'Regular Days',
      icon: Icons.directions_bus_rounded,
      accentColor: Color(0xFF0D4744),
      gradientStart: Color(0xFF0D4744),
      gradientEnd: Color(0xFF13B2AA),
    ),
    ShuttleOption(
      label: 'During Exams',
      icon: Icons.menu_book_rounded,
      accentColor: Color(0xFF1B5C6A),
      gradientStart: Color(0xFF1B3A5C),
      gradientEnd: Color(0xFF1B7C8A),

    ),
    ShuttleOption(
      label: 'During Ramzan',
      icon: Icons.nights_stay_rounded,
      accentColor: Color(0xFF3B4FD8),
      gradientStart: Color(0xFF1B2FA8),
      gradientEnd: Color(0xFF5B6FE8),
    ),
    ShuttleOption(
      label: 'During Sports Week',
      icon: Icons.sports_soccer_rounded,
      accentColor: Color(0xFF0D7C5A),
      gradientStart: Color(0xFF0D5C3A),
      gradientEnd: Color(0xFF13C27A),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF0F7),
      body: Column(
        children: [
          // ── Blue gradient header (same as Faculty screen)
          _buildHeader(context),

          // ── Body with curved top
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -28),
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFEEF0F7),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 22),
                    // Section label
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Container(
                            width: 3,
                            height: 14,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3B4FD8),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'QUICK ACCESS',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: Color(0xFF8A8FAA),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Grid
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 1.08,
                          padding: const EdgeInsets.only(bottom: 24),
                          physics: const NeverScrollableScrollPhysics(),
                          children: _options
                              .map((opt) => _ShuttleCard(option: opt))
                              .toList(),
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
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        bottom: 48,
        left: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2B3FD0), Color(0xFF3B4FD8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles — same as Faculty screen
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            top: -10,
            right: 10,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.10),
              ),
            ),
          ),

          // Header row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Title + subtitle
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shuttle Schedule',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Campus transport timings',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              // Count pill
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.30),
                    width: 1,
                  ),
                ),
                child: const Text(
                  '4 Routes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// SHUTTLE CARD — white card style matching Faculty screen
// ─────────────────────────────────────────

class _ShuttleCard extends StatefulWidget {
  final ShuttleOption option;
  const _ShuttleCard({required this.option});

  @override
  State<_ShuttleCard> createState() => _ShuttleCardState();
}

class _ShuttleCardState extends State<_ShuttleCard> {
  bool _pressed = false;

  // Pastel icon bg derived per option
  Color get _iconBg {
    final base = widget.option.gradientEnd;
    return base.withOpacity(0.13);
  }

  @override
  Widget build(BuildContext context) {
    final opt = widget.option;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        opt.onTap?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        if (widget.option.label == 'Regular Days') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ShuttleFromTo(),
            ),
          );
        }
        else if (widget.option.label == 'During Exams') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ShuttleFromTo(),
            ),
          );
        }
        else if (widget.option.label == 'During Ramzan') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ShuttleFromTo(),
            ),
          );
        }
        else if (widget.option.label == 'During Sports Week') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ShuttleFromTo(),
            ),
          );
        }
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3B4FD8).withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.fromLTRB(16, 18, 12, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon badge — pastel bg + gradient-colored icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  opt.icon,
                  color: opt.gradientEnd,
                  size: 26,
                ),
              ),
              const Spacer(),
              // Label
              Text(
                opt.label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A2E),
                  letterSpacing: 0.1,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              // Sub-row with arrow
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'View schedule',
                      style: TextStyle(
                        fontSize: 12,
                        color: opt.gradientEnd.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: Color(0xFFAAAAAA),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}