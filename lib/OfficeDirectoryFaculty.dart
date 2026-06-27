import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─── Shared Design Tokens ─────────────────────────────────────────────────────

abstract class AppColors {
  static const Color primary       = Color(0xFF2E4BDB);
  static const Color primaryLight  = Color(0xFF4D6AFF);
  static const Color gradientStart = Color(0xFF1C3FD4);
  static const Color gradientEnd   = Color(0xFF3A5CE8);
  static const Color scaffoldBg    = Color(0xFFF0F3FF);
  static const Color cardBg        = Color(0xFFFFFFFF);
  static const Color surfaceAlt    = Color(0xFFECEFF9);
  static const Color textPrimary   = Color(0xFF0D1236);
  static const Color textSecondary = Color(0xFF5B6494);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color border        = Color(0xFFDDE2F5);
  static const Color shadowColor   = Color(0xFF1C3FD4);
  static const Color accentOrange  = Color(0xFFFF8C42);
}

// Department → accent color
const Map<String, Color> _deptColors = {
  'Computer Science':   Color(0xFF2E4BDB),
  'Electrical Engineer': Color(0xFFFF8C42),
  'Civil Engineering':  Color(0xFF1DAF6E),
  'Software Engineer':  Color(0xFF9B7FFF),
};

Color _deptColor(String dept) =>
    _deptColors.entries
        .firstWhere(
          (e) => dept.toLowerCase().contains(e.key.toLowerCase()),
      orElse: () => const MapEntry('', AppColors.primary),
    )
        .value;

// ─── Faculty Model ────────────────────────────────────────────────────────────

class FacultyMember {
  final String name;
  final String department;
  final String location;

  const FacultyMember({
    required this.name,
    required this.department,
    required this.location,
  });
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

const List<FacultyMember> _faculty = [
  FacultyMember(
    name: 'Mr Bilal Shabir Qaisar',
    department: 'Computer Science',
    location: 'A Block (Ist Floor)',
  ),
  FacultyMember(
    name: 'Mr Bilal Shabir Qaisar',
    department: 'Civil Engineering',
    location: 'C Block - FacultyOffices (G Floor)',
  ),
  FacultyMember(
    name: 'Dr. Bilal Shabir Qaisar',
    department: 'Electrical Engineer',
    location: 'W Block- PHD offices (2nd Floor)',
  ),
  FacultyMember(
    name: 'Dr. Ahmed Shabir Qaisar',
    department: 'Computer Science',
    location: 'D Block (Ist Floor)',
  ),
  FacultyMember(
    name: 'Mr Ali Shabir Qaisar',
    department: 'Software Engineer',
    location: 'A Block (Ist Floor)',
  ),
];

// ─── Faculty Directory Screen ─────────────────────────────────────────────────

class FacultyDirectoryScreen extends StatefulWidget {
  const FacultyDirectoryScreen({super.key});

  @override
  State<FacultyDirectoryScreen> createState() => _FacultyDirectoryScreenState();
}

class _FacultyDirectoryScreenState extends State<FacultyDirectoryScreen> {
  final _searchController = TextEditingController();
  List<FacultyMember> _filtered = _faculty;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? _faculty
          : _faculty
          .where((f) =>
      f.name.toLowerCase().contains(q) ||
          f.department.toLowerCase().contains(q))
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
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Header gradient ───────────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 200,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft:  Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
            ),
          ),
          Positioned(
            top: -30, right: -30,
            child: Container(
              width: 150, height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),

          // ── Content ───────────────────────────────────────────
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.maybePop(context),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.2),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.35),
                                width: 1.2),
                          ),
                          child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Faculty & Teachers',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.4,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Find faculty by name or department',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_faculty.length} Faculty',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Search bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: _SearchBar(controller: _searchController),
                ),

                const SizedBox(height: 24),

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
                            ? 'No results found'
                            : 'DIRECTORY',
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

                // List
                Expanded(
                  child: _filtered.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_search_rounded,
                            size: 52,
                            color: AppColors.textSecondary
                                .withOpacity(0.35)),
                        const SizedBox(height: 12),
                        const Text(
                          'No faculty found',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding:
                    const EdgeInsets.fromLTRB(22, 0, 22, 28),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 12),
                    itemBuilder: (_, i) =>
                        _FacultyCard(member: _filtered[i]),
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
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.search_rounded,
              size: 22,
              color: AppColors.textSecondary.withOpacity(0.7)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintText: 'Search by teacher or department',
                hintStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary.withOpacity(0.55),
                ),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (_, value, __) => value.text.isNotEmpty
                ? GestureDetector(
              onTap: () => controller.clear(),
              child: Container(
                width: 22, height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceAlt,
                ),
                child: const Icon(Icons.close_rounded,
                    size: 14, color: AppColors.textSecondary),
              ),
            )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

// ─── Faculty Card ─────────────────────────────────────────────────────────────

class _FacultyCard extends StatefulWidget {
  final FacultyMember member;
  const _FacultyCard({required this.member});

  @override
  State<_FacultyCard> createState() => _FacultyCardState();
}

class _FacultyCardState extends State<_FacultyCard> {
  bool _pressed = false;

  String get _initials {
    final parts = widget.member.name
        .replaceAll(RegExp(r'^(Mr|Dr|Ms|Prof)\.?\s*', caseSensitive: false), '')
        .trim()
        .split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0].substring(0, 2).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final accent = _deptColor(widget.member.department);

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp:   (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: Container(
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
              // ── Top info row ────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Row(
                  children: [
                    // Avatar circle with initials
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.12),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: accent.withOpacity(0.25), width: 1.5),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _initials,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: accent,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Name + department
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.member.name,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // Department chip
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: accent.withOpacity(0.09),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.member.department,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Arrow
                    Container(
                      width: 30, height: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withOpacity(0.08),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 13,
                        color: accent.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Divider ─────────────────────────────────────
              Container(
                height: 1,
                color: AppColors.border,
                margin: const EdgeInsets.symmetric(horizontal: 16),
              ),

              // ── Location row ────────────────────────────────
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 30, height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.accentOrange.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.location_on_rounded,
                        size: 16,
                        color: AppColors.accentOrange,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.member.location,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                          letterSpacing: 0.1,
                        ),
                      ),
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
}