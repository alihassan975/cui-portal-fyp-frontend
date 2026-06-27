import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled2/attendance.dart';
import 'package:untitled2/marks.dart';

// ─── Shared Design Tokens (identical to CampusRooms / MarksScreen) ────────────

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
}

// ─── Feature Grid Item Model ──────────────────────────────────────────────────

class FeatureItem {
  final String label;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const FeatureItem({
    required this.label,
    required this.icon,
    this.iconColor = AppColors.primary,
    this.onTap,
  });
}

// ─── Course Data Model ────────────────────────────────────────────────────────

class CourseInfo {
  final String title;
  final String courseCode;
  final int creditHours;
  final String instructor;

  const CourseInfo({
    required this.title,
    required this.courseCode,
    required this.creditHours,
    required this.instructor,
  });
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

const CourseInfo course = CourseInfo(
  title: 'Compiler Construction',
  courseCode: 'CSC441',
  creditHours: 3,
  instructor: 'Prof. Mr.Bilal',
);

final List<FeatureItem> features = [
  FeatureItem(
    label: 'Notifications',
    icon: Icons.campaign_rounded,
    iconColor: Color(0xFFE03B3B),
  ),
  FeatureItem(
    label: 'Attendance',
    icon: Icons.fact_check_rounded,
    iconColor: Color(0xFF00B8A9),
  ),
  FeatureItem(
    label: 'Marks',
    icon: Icons.assignment_rounded,
    iconColor: Color(0xFF5B6494),
  ),
  FeatureItem(
    label: 'GDB',
    icon: Icons.person_search_rounded,
    iconColor: Color(0xFF00B8A9),
  ),
  FeatureItem(
    label: 'Assignments',
    icon: Icons.edit_document,
    iconColor: Color(0xFF2E4BDB),
  ),
  FeatureItem(
    label: 'MDB',
    icon: Icons.groups_rounded,
    iconColor: Color(0xFF5B6494),
  ),
  FeatureItem(
    label: 'Lecture Hub',
    icon: Icons.play_lesson_rounded,
    iconColor: Color(0xFFFF8C42),
  ),
  FeatureItem(
    label: 'Quizzes',
    icon: Icons.quiz_rounded,
    iconColor: Color(0xFF00B8A9),
  ),
  FeatureItem(
    label: 'Resources',
    icon: Icons.menu_book_rounded,
    iconColor: Color(0xFF9B7FFF),
  ),
  FeatureItem(
    label: 'Course Info',
    icon: Icons.info_rounded,
    iconColor: Color(0xFF5B6494),
  ),
];

// ─── Course Detail Screen ─────────────────────────────────────────────────────

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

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
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
            ),
          ),

          // Decorative circle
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
                // Welcome bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                  child: const _WelcomeBar(studentId: 'CIIT/SP23-BCS-155/SWL'),
                ),

                const SizedBox(height: 16),

                // Profile section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: const _ProfileSection(),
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
                        // Course info card
                        _CourseCard(course: course),

                        const SizedBox(height: 20),

                        // Feature grid
                        _FeatureGrid(items: features),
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

        // Profile picture card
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

// ─── Course Card ──────────────────────────────────────────────────────────────

class _CourseCard extends StatelessWidget {
  final CourseInfo course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.07),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Course title
          Text(
            course.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: -0.3,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 14),

          // Divider
          Container(height: 1, color: AppColors.border),

          const SizedBox(height: 14),

          // Course code + credit hours row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _InfoChip(
                icon: Icons.tag_rounded,
                label: course.courseCode,
                accent: AppColors.primary,
              ),
              const SizedBox(width: 10),
              _InfoChip(
                icon: Icons.access_time_rounded,
                label: '${course.creditHours} Credit Hours',
                accent: const Color(0xFF00B8A9),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Instructor
          _InfoChip(
            icon: Icons.person_rounded,
            label: course.instructor,
            accent: const Color(0xFF9B7FFF),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.18), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: accent,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Feature Grid ─────────────────────────────────────────────────────────────

class _FeatureGrid extends StatelessWidget {
  final List<FeatureItem> items;
  const _FeatureGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = [];
    for (int i = 0; i < items.length; i += 3) {
      final rowItems = items.sublist(i, (i + 3).clamp(0, items.length));
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              ...rowItems.map(
                    (item) => Expanded(child: _FeatureTile(item: item)),
              ),
              if (rowItems.length < 3)
                ...List.generate(
                  3 - rowItems.length,
                      (_) => const Expanded(child: SizedBox()),
                ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

// ─── Feature Tile ─────────────────────────────────────────────────────────────

class _FeatureTile extends StatefulWidget {
  final FeatureItem item;
  const _FeatureTile({required this.item});

  @override
  State<_FeatureTile> createState() => _FeatureTileState();
}

class _FeatureTileState extends State<_FeatureTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        if (widget.item.label == 'Attendance') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AttendanceScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Quizzes') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const QuizScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Assignments') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AssignmentScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Course Info') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CourseInfoScreen(),
            ),
          );
        }
        else if (widget.item.label == 'MDB') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const MDBScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Marks') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const MarksScreen(),
            ),
          );
        }
        else if (widget.item.label == 'GDB') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const GDBScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Lecture Hub') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const LectureHubScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Resources') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ResourcesScreen(),
            ),
          );
        }
        else if (widget.item.label == 'Notifications') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const NotificationsScreen(),
            ),
          );
        }
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon container
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: widget.item.iconColor.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  widget.item.icon,
                  size: 22,
                  color: widget.item.iconColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.item.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ═══════════════════════════════════════════════════════════════════════════════
// DUMMY SCREENS — All 8 feature screens for the Student Portal
// Import this file: import 'package:untitled2/dummy_screens.dart';
// ═══════════════════════════════════════════════════════════════════════════════

// ─── Shared App Bar ───────────────────────────────────────────────────────────

PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: AppColors.gradientStart,
    foregroundColor: Colors.white,
    elevation: 0,
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: -0.2,
      ),
    ),
    flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    ),
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
      onPressed: () => Navigator.pop(context),
    ),
  );
}

// ─── Empty State Widget ───────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final Color? iconColor;

  const _EmptyState({
    required this.icon,
    required this.message,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: (iconColor ?? AppColors.primary).withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 40,
              color: (iconColor ?? AppColors.primary).withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            message,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Card Widget ───────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final Widget child;
  const _InfoCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.07),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─── Action Button (Download / Upload) ───────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
        decoration: BoxDecoration(
          color: color.withOpacity(0.09),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.22), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Time Info Row ────────────────────────────────────────────────────────────

class _TimeRow extends StatelessWidget {
  final String uploadTime;
  final String deadline;

  const _TimeRow({required this.uploadTime, required this.deadline});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TimeChip(
          icon: Icons.upload_rounded,
          label: 'Uploaded',
          value: uploadTime,
          color: const Color(0xFF00B8A9),
        ),
        const SizedBox(width: 10),
        _TimeChip(
          icon: Icons.timer_rounded,
          label: 'Deadline',
          value: deadline,
          color: const Color(0xFFE03B3B),
        ),
      ],
    );
  }
}

class _TimeChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _TimeChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.07),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.18), width: 1),
        ),
        child: Row(
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 1. Notifications Screen
// ═══════════════════════════════════════════════════════════════════════════════

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Notifications'),
      body: const _EmptyState(
        icon: Icons.notifications_off_rounded,
        message: 'No Notifications Available',
        iconColor: Color(0xFFE03B3B),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 2. GDB Screen
// ═══════════════════════════════════════════════════════════════════════════════

class GDBScreen extends StatelessWidget {
  const GDBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'GDB'),
      body: const _EmptyState(
        icon: Icons.person_search_rounded,
        message: 'No GDB Available',
        iconColor: Color(0xFF00B8A9),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 3. MDB Screen
// ═══════════════════════════════════════════════════════════════════════════════

class MDBScreen extends StatelessWidget {
  const MDBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'MDB'),
      body: const _EmptyState(
        icon: Icons.groups_rounded,
        message: 'No Data Available',
        iconColor: Color(0xFF5B6494),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 4. Quizzes Screen
// ═══════════════════════════════════════════════════════════════════════════════

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Quizzes'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: _InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00B8A9).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.quiz_rounded,
                      size: 22,
                      color: Color(0xFF00B8A9),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quiz Available',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Quiz 1 – Compiler Construction',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(height: 1, color: AppColors.border),
              const SizedBox(height: 16),
              const _TimeRow(
                uploadTime: '10 Jan 2025, 9:00 AM',
                deadline: '13 Jan 2025, 11:59 PM',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.download_rounded,
                    label: 'Download',
                    color: AppColors.primary,
                    onTap: () {},
                  ),
                  const SizedBox(width: 10),
                  _ActionButton(
                    icon: Icons.upload_rounded,
                    label: 'Upload',
                    color: const Color(0xFF00B8A9),
                    onTap: () {},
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

// ═══════════════════════════════════════════════════════════════════════════════
// 5. Assignments Screen
// ═══════════════════════════════════════════════════════════════════════════════

class AssignmentScreen extends StatelessWidget {
  const AssignmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Assignments'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: _InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.edit_document,
                      size: 22,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Assignment Available',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Assignment 1 – Lexical Analyzer',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(height: 1, color: AppColors.border),
              const SizedBox(height: 16),
              const _TimeRow(
                uploadTime: '08 Jan 2025, 8:00 AM',
                deadline: '15 Jan 2025, 11:59 PM',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.download_rounded,
                    label: 'Download',
                    color: AppColors.primary,
                    onTap: () {},
                  ),
                  const SizedBox(width: 10),
                  _ActionButton(
                    icon: Icons.upload_rounded,
                    label: 'Upload',
                    color: const Color(0xFF00B8A9),
                    onTap: () {},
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

// ═══════════════════════════════════════════════════════════════════════════════
// 6. Course Info Screen
// ═══════════════════════════════════════════════════════════════════════════════

class CourseInfoScreen extends StatelessWidget {
  const CourseInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> infoItems = [
      {
        'label': 'Course Name',
        'value': 'Compiler Construction',
        'icon': Icons.book_rounded,
        'color': const Color(0xFF2E4BDB),
      },
      {
        'label': 'Course Code',
        'value': 'CSC441',
        'icon': Icons.tag_rounded,
        'color': const Color(0xFF00B8A9),
      },
      {
        'label': 'Instructor',
        'value': 'Prof. Mr. Bilal',
        'icon': Icons.person_rounded,
        'color': const Color(0xFF9B7FFF),
      },
      {
        'label': 'Credit Hours',
        'value': '3 Credit Hours',
        'icon': Icons.access_time_rounded,
        'color': const Color(0xFFFF8C42),
      },
      {
        'label': 'Section',
        'value': 'BCS-6A',
        'icon': Icons.groups_rounded,
        'color': const Color(0xFF5B6494),
      },
      {
        'label': 'Semester',
        'value': 'Spring 2025',
        'icon': Icons.calendar_month_rounded,
        'color': const Color(0xFFE03B3B),
      },
    ];

    final List<String> syllabusTopics = [
      'Introduction to Compilers & Phases',
      'Lexical Analysis & Regular Expressions',
      'Syntax Analysis – Top-Down Parsing',
      'Syntax Analysis – Bottom-Up Parsing',
      'Semantic Analysis & Symbol Table',
      'Intermediate Code Generation',
      'Code Optimization Techniques',
      'Code Generation & Target Machine',
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Course Info'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Course details card ──
            _InfoCard(
              child: Column(
                children: infoItems.asMap().entries.map((entry) {
                  final item = entry.value;
                  final isLast = entry.key == infoItems.length - 1;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: (item['color'] as Color).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item['icon'] as IconData,
                                size: 18,
                                color: item['color'] as Color,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['label'] as String,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item['value'] as String,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isLast) Container(height: 1, color: AppColors.border),
                    ],
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // ── Syllabus card ──
            _InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Syllabus',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(height: 1, color: AppColors.border),
                  const SizedBox(height: 14),
                  ...syllabusTopics.asMap().entries.map(
                        (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Center(
                              child: Text(
                                '${entry.key + 1}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 7. Resources Screen
// ═══════════════════════════════════════════════════════════════════════════════

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> books = [
      {
        'title': 'Data Structures by Tanenbaum',
        'subtitle': 'Reference Book – Data Structures & Algorithms',
        'color': const Color(0xFF9B7FFF),
      },
      {
        'title': 'Operating Systems Concepts',
        'subtitle': 'Reference Book – OS Fundamentals',
        'color': const Color(0xFF00B8A9),
      },
      {
        'title': 'Computer Networks by Kurose',
        'subtitle': 'Reference Book – Networking Concepts',
        'color': const Color(0xFFFF8C42),
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Resources'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: books.asMap().entries.map((entry) {
            final i = entry.key;
            final book = entry.value;
            final color = book['color'] as Color;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _InfoCard(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 58,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: color.withOpacity(0.2), width: 1),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.menu_book_rounded, size: 22, color: color),
                          const SizedBox(height: 4),
                          Text(
                            'Book\n${i + 1}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book['title'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            book['subtitle'] as String,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.download_rounded, size: 18, color: color),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 8. Lecture Hub Screen
// ═══════════════════════════════════════════════════════════════════════════════

class LectureHubScreen extends StatelessWidget {
  const LectureHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> lectures = [
      {
        'number': 1,
        'topic': 'Introduction to Compilers & Compilation Phases',
        'date': '05 Jan 2025',
      },
      {
        'number': 2,
        'topic': 'Lexical Analysis & Tokenization',
        'date': '08 Jan 2025',
      },
      {
        'number': 3,
        'topic': 'Context-Free Grammars & Parsing Techniques',
        'date': '12 Jan 2025',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: _buildAppBar(context, 'Lecture Hub'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: lectures.map((lec) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _InfoCard(
                child: Row(
                  children: [
                    // PDF icon block
                    Container(
                      width: 48,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE03B3B).withOpacity(0.09),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFE03B3B).withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.picture_as_pdf_rounded,
                            size: 22,
                            color: Color(0xFFE03B3B),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Lec\n${lec['number']}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFE03B3B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    // Topic info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Lecture ${lec['number']}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            lec['topic'] as String,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_rounded,
                                size: 11,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                lec['date'] as String,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Download button
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.09),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.download_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}