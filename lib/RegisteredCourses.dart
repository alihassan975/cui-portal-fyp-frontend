import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled2/CourseDetailScreen.dart';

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
  static const Color failRed       = Color(0xFFE03B3B);
  static const Color failBg        = Color(0xFFFDECEC);
}

// Per-course accent colors — cycles through the palette
const List<Color> _courseAccents = [
  Color(0xFF2E4BDB), // indigo
  Color(0xFF00B8A9), // teal
  Color(0xFF9B7FFF), // violet
  Color(0xFFFF8C42), // orange
  Color(0xFF1DAF6E), // green
  Color(0xFFFF5C72), // rose
];

// ─── Course Data Model ────────────────────────────────────────────────────────

class CourseData {
  final String code;
  final String name;
  final String credits;
  final String section;

  const CourseData({
    required this.code,
    required this.name,
    required this.credits,
    required this.section,
  });
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

const List<CourseData> _courses = [
  CourseData(code: 'CSC 441', name: 'Compiler Construction',  credits: '3 Credits', section: 'BCS 7 C'),
  CourseData(code: 'CSC 441', name: 'Information Security',   credits: '3 Credits', section: 'BCS 7 C'),
  CourseData(code: 'CSC 441', name: 'Machine Learning',       credits: '4 Credits', section: 'BCS 7 C'),
  CourseData(code: 'CSC 441', name: 'HRM',                    credits: '3 Credits', section: 'BCS 7 C'),
  CourseData(code: 'CSC 441', name: 'HCI',                    credits: '3 Credits', section: 'BCS 7 C'),
  CourseData(code: 'CSC 441', name: 'Discrete Mathematics',   credits: '3 Credits', section: 'BCS 7 C'),
];

// ─── Student Portal Screen ────────────────────────────────────────────────────

class StudentPortalScreen extends StatelessWidget {
  const StudentPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Header gradient band ──────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 220,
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
              children: [
                // Welcome bar + profile (inside gradient zone)
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                  child: Column(
                    children: const [
                      _WelcomeBar(studentId: 'CIIT/SP23-BCS-155/SWL'),
                      SizedBox(height: 16),
                      _ProfileSection(),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Scrollable body
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section label
                        _SectionLabel(text: 'REGISTERED COURSES'),
                        const SizedBox(height: 14),

                        // 2-column course grid
                        _CourseGrid(courses: _courses),
                      ],
                    ),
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

// ─── Welcome Bar ──────────────────────────────────────────────────────────────

class _WelcomeBar extends StatelessWidget {
  final String studentId;
  const _WelcomeBar({required this.studentId});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: const Icon(Icons.person_rounded,
                size: 16, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Welcome: $studentId',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.1,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Active',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Profile Section ──────────────────────────────────────────────────────────

class _ProfileSection extends StatelessWidget {
  const _ProfileSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // University logo + name
        Expanded(
          child: Row(
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.15),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.35), width: 1.5),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/COMSATS_new_logo.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'COMSATS University\nIslamabad',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.4,
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),

        // Profile photo card
        Container(
          width: 130, height: 110,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withOpacity(0.15),
            border: Border.all(
                color: Colors.white.withOpacity(0.3), width: 1.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.2),
                ),
                child: const Icon(Icons.person_rounded,
                    size: 26, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                'Profile Photo',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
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
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
            letterSpacing: 1.3,
          ),
        ),
        const Spacer(),
        Text(
          '${_courses.length} courses',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

// ─── Course Grid ──────────────────────────────────────────────────────────────

class _CourseGrid extends StatelessWidget {
  final List<CourseData> courses;
  const _CourseGrid({required this.courses});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (int i = 0; i < courses.length; i += 2) {
      final left  = courses[i];
      final right = (i + 1 < courses.length) ? courses[i + 1] : null;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CourseCard(
                  course: left,
                  accent: _courseAccents[i % _courseAccents.length],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: right != null
                    ? CourseCard(
                  course: right,
                  accent: _courseAccents[(i + 1) % _courseAccents.length],
                )
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

// ─── Course Card ──────────────────────────────────────────────────────────────

class CourseCard extends StatefulWidget {
  final CourseData course;
  final Color accent;

  const CourseCard({
    super.key,
    required this.course,
    required this.accent,
  });

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    final creditNum = widget.course.credits.split(' ')[0];

    return GestureDetector(
      onTap: () {

        if (widget.course.name == 'Compiler Construction') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        } else if (widget.course.name == 'Information Security') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        } else if (widget.course.name == 'Machine Learning') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        } else if (widget.course.name == 'HRM') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        } else if (widget.course.name == 'HCI') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        } else if (widget.course.name == 'Discrete Mathematics') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CourseDetailScreen(),
            ),
          );

        }

      },
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_)   => setState(() => _pressed = false),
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
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Accent header strip ─────────────────────────
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: const BorderRadius.only(
                    topLeft:  Radius.circular(19),
                    topRight: Radius.circular(19),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Course code pill ──────────────────────
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        widget.course.code,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: accent,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── Course name ───────────────────────────
                    Text(
                      widget.course.name,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.35,
                        letterSpacing: -0.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 10),

                    // ── Credits + section row ─────────────────
                    Row(
                      children: [
                        // Credits badge
                        Container(
                          width: 22, height: 22,
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            creditNum,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Credits',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        // Section chip
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceAlt,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            widget.course.section,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ── Attendance summary row ────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Attendance summary',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),

                    // Attendance bar (red — same as original)
                    Container(
                      height: 7,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: 0.35, // same visual weight as original red bar
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.failRed,
                            borderRadius: BorderRadius.circular(10),
                          ),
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