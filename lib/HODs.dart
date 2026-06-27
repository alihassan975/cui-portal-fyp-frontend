import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─── Design Tokens ────────────────────────────────────────────────────────────

abstract class AppColors {
  static const Color primary       = Color(0xFF2E4BDB);
  static const Color gradientStart = Color(0xFF1C3FD4);
  static const Color gradientEnd   = Color(0xFF3A5CE8);
  static const Color scaffoldBg    = Color(0xFFF0F3FF);
  static const Color cardBg        = Color(0xFFFFFFFF);
  static const Color surfaceAlt    = Color(0xFFECEFF9);
  static const Color textPrimary   = Color(0xFF0D1236);
  static const Color textSecondary = Color(0xFF5B6494);
  static const Color border        = Color(0xFFDDE2F5);
  static const Color shadowColor   = Color(0xFF1C3FD4);

  // Department accent tints
  static const Color csAccent      = Color(0xFF4D6AFF);
  static const Color eeAccent      = Color(0xFFFF8C42);
  static const Color civAccent     = Color(0xFF1DAF6E);
  static const Color chemAccent    = Color(0xFF9B7FFF);
  static const Color bioAccent     = Color(0xFFE03B3B);
  static const Color foodAccent    = Color(0xFFFF6B9D);
  static const Color mathAccent    = Color(0xFF00B4D8);
  static const Color physAccent    = Color(0xFFFFB703);
}

// ─── Data Models ─────────────────────────────────────────────────────────────

class HodInfo {
  final String name;
  final String department;
  final Color accentColor;

  const HodInfo({
    required this.name,
    required this.department,
    required this.accentColor,
  });
}

// ─── Sample Data ─────────────────────────────────────────────────────────────

final List<HodInfo> allHods = [
  HodInfo(
    name: 'Dr. Ahmed',
    department: 'Computer Science',
    accentColor: AppColors.csAccent,
  ),
  HodInfo(
    name: 'Dr. Ahmed',
    department: 'Food Science',
    accentColor: AppColors.foodAccent,
  ),
  HodInfo(
    name: 'Dr. Ali',
    department: 'Chemistry',
    accentColor: AppColors.chemAccent,
  ),
  HodInfo(
    name: 'Dr. Akbar',
    department: 'Civil Engineering',
    accentColor: AppColors.civAccent,
  ),
  HodInfo(
    name: 'Dr. Ali',
    department: 'Computer Science',
    accentColor: AppColors.csAccent,
  ),
  HodInfo(
    name: 'Dr. Sara',
    department: 'Electrical Engineering',
    accentColor: AppColors.eeAccent,
  ),
  HodInfo(
    name: 'Dr. Bilal',
    department: 'Mathematics',
    accentColor: AppColors.mathAccent,
  ),
  HodInfo(
    name: 'Dr. Fatima',
    department: 'Physics',
    accentColor: AppColors.physAccent,
  ),
];

// ─── HODs Screen ─────────────────────────────────────────────────────────────

class HodsScreen extends StatefulWidget {
  const HodsScreen({super.key});

  @override
  State<HodsScreen> createState() => _HodsScreenState();
}

class _HodsScreenState extends State<HodsScreen> {
  final _searchController = TextEditingController();
  List<HodInfo> _filtered = allHods;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? allHods
          : allHods
          .where((h) =>
      h.name.toLowerCase().contains(q) ||
          h.department.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Gradient header band ──────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 210,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
            ),
          ),

          // Decorative circles
          Positioned(
            top: -40, right: -40,
            child: Container(
              width: 160, height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            top: 40, right: 40,
            child: Container(
              width: 70, height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),

          // ── All content ───────────────────────────────────────
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                  child: _HeaderRow(),
                ),

                const SizedBox(height: 16),

                // Search bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: _SearchBar(controller: _searchController),
                ),

                const SizedBox(height: 20),

                // Section label
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: [
                      Container(
                        width: 3, height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _filtered.isEmpty
                            ? 'NO RESULTS'
                            : '${_filtered.length} HOD${_filtered.length == 1 ? '' : 'S'} FOUND',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                          letterSpacing: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // HOD cards list
                Expanded(
                  child: _filtered.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 64, height: 64,
                          decoration: const BoxDecoration(
                            color: AppColors.surfaceAlt,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.search_off_rounded,
                            size: 30,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'No HODs found',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 32),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 12),
                    itemBuilder: (_, i) =>
                        _HodCard(hod: _filtered[i]),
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

// ─── Header Row ───────────────────────────────────────────────────────────────

class _HeaderRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ── Back button (replaces menu icon) ──────────────────
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: Colors.white.withOpacity(0.3), width: 1),
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
          ),
        ),
        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'HODs Directory',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Heads of Departments',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Search Bar ───────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  const _SearchBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(Icons.search_rounded,
                size: 17, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintText: 'Search by Department or Name…',
                hintStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── HOD Card ─────────────────────────────────────────────────────────────────

class _HodCard extends StatelessWidget {
  final HodInfo hod;
  const _HodCard({required this.hod});

  // Generate initials from name (e.g. "Dr. Ahmed" → "DA")
  String get _initials {
    final parts = hod.name.replaceAll('Dr.', '').trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0].substring(0, 2).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Gradient header strip ────────────────────────────
          Container(
            height: 52,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.gradientStart, AppColors.gradientEnd],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(19),
                topRight: Radius.circular(19),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Avatar initials circle
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.4), width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _initials,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    hod.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
                // ── Office badge removed ──
              ],
            ),
          ),

          // ── Department row ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
            child: Row(
              children: [
                // Department icon badge
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: hod.accentColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(Icons.school_outlined,
                      size: 20, color: hod.accentColor),
                ),
                const SizedBox(width: 12),

                // Department pill
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: hod.accentColor.withOpacity(0.09),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: hod.accentColor.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      hod.department,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: hod.accentColor,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ),
                ),

                // ── Chevron removed ──
              ],
            ),
          ),
        ],
      ),
    );
  }
}