import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─── Design Tokens ────────────────────────────────────────────────────────────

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

  static const Color passGreen  = Color(0xFF1DAF6E);
  static const Color passBg     = Color(0xFFE8F8F0);
  static const Color failRed    = Color(0xFFE03B3B);
  static const Color failBg     = Color(0xFFFDECEC);

  static const Color quizAccent   = Color(0xFF4D6AFF);
  static const Color assignAccent = Color(0xFF9B7FFF);
  static const Color midAccent    = Color(0xFFFF8C42);
  static const Color finalAccent  = Color(0xFF1DAF6E);
}

// ─── Data Models ──────────────────────────────────────────────────────────────

enum MarkStatus { fail, pass }

class MarkItem {
  final String label;
  final String score;
  final String date;
  final MarkStatus status;
  final IconData icon;

  const MarkItem({
    required this.label,
    required this.score,
    required this.date,
    required this.status,
    required this.icon,
  });
}

class MarkSection {
  final String title;
  final List<MarkItem> items;
  final Color accent;
  final IconData sectionIcon;

  const MarkSection({
    required this.title,
    required this.items,
    required this.accent,
    required this.sectionIcon,
  });
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

final List<MarkSection> markSections = [
  MarkSection(
    title: 'Quizzes',
    accent: AppColors.quizAccent,
    sectionIcon: Icons.quiz_rounded,
    items: [
      MarkItem(
        label: 'Quiz 1', score: '7.5/10', date: 'April 13, 2026',
        status: MarkStatus.fail, icon: Icons.edit_note_rounded,
      ),
      MarkItem(
        label: 'Quiz 2', score: '9.5/10', date: 'April 13, 2026',
        status: MarkStatus.pass, icon: Icons.edit_note_rounded,
      ),
    ],
  ),
  MarkSection(
    title: 'Assignments',
    accent: AppColors.assignAccent,
    sectionIcon: Icons.assignment_rounded,
    items: [
      MarkItem(
        label: 'Ass 1', score: '7.5/10', date: 'April 13, 2026',
        status: MarkStatus.fail, icon: Icons.assignment_outlined,
      ),
      MarkItem(
        label: 'Ass 1', score: '9.5/10', date: 'April 13, 2026',
        status: MarkStatus.pass, icon: Icons.assignment_outlined,
      ),
    ],
  ),
  MarkSection(
    title: 'Mid Term',
    accent: AppColors.midAccent,
    sectionIcon: Icons.menu_book_rounded,
    items: [
      MarkItem(
        label: 'Marks', score: '18/25', date: 'April 13, 2026',
        status: MarkStatus.fail, icon: Icons.menu_book_outlined,
      ),
    ],
  ),
  MarkSection(
    title: 'Final Term',
    accent: AppColors.finalAccent,
    sectionIcon: Icons.workspace_premium_rounded,
    items: [
      MarkItem(
        label: 'Marks', score: '18/50', date: 'April 13, 2026',  // ← changed 25 → 50
        status: MarkStatus.pass, icon: Icons.menu_book_outlined,
      ),
    ],
  ),
];

// ─── Marks Screen ─────────────────────────────────────────────────────────────

class MarksScreen extends StatelessWidget {
  const MarksScreen({super.key});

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
            height: 240,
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

          // ── Decorative circles ────────────────────────────────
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
              width: 80, height: 80,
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
                // Welcome bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                  child: const _WelcomeBar(studentId: 'CIIT/SP23-BCS-155/SWL'),
                ),

                const SizedBox(height: 14),

                // Profile + logo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: const _ProfileSection(),
                ),

                const SizedBox(height: 20),

                // ── Scrollable body ───────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Summary strip removed ──

                        // Section label
                        const _SectionLabel(text: 'ACADEMIC RESULTS'),
                        const SizedBox(height: 14),

                        // Mark section cards
                        ...markSections.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _SectionCard(section: s),
                        )),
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
        color: Colors.white.withOpacity(0.15),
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
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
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
                letterSpacing: 0.4,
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
                    color: Colors.white.withOpacity(0.35), width: 1.5,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/COMSATS_new_logo.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.school_rounded, color: Colors.white, size: 28,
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
          width: 130, height: 108,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withOpacity(0.15),
            border: Border.all(
              color: Colors.white.withOpacity(0.3), width: 1.5,
            ),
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
      ],
    );
  }
}

// ─── Section Card ─────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final MarkSection section;
  const _SectionCard({required this.section});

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
          // Section header
          Container(
            height: 52,
            decoration: BoxDecoration(
              color: section.accent.withOpacity(0.07),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(19),
                topRight: Radius.circular(19),
              ),
              border: Border(
                bottom: BorderSide(
                  color: section.accent.withOpacity(0.12), width: 1,
                ),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: section.accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(section.sectionIcon,
                      size: 17, color: section.accent),
                ),
                const SizedBox(width: 10),
                Text(
                  section.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: section.accent,
                    letterSpacing: -0.1,
                  ),
                ),
                // ── "entries" badge removed ──
              ],
            ),
          ),

          // Mark rows
          ...section.items.asMap().entries.map((entry) {
            final i    = entry.key;
            final item = entry.value;
            final isLast = i == section.items.length - 1;
            return Column(
              children: [
                _MarkRow(item: item, accent: section.accent),
                if (!isLast)
                  const Divider(
                    height: 1, thickness: 1,
                    color: AppColors.border,
                    indent: 16, endIndent: 16,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

// ─── Mark Row ─────────────────────────────────────────────────────────────────

class _MarkRow extends StatelessWidget {
  final MarkItem item;
  final Color accent;
  const _MarkRow({required this.item, required this.accent});

  @override
  Widget build(BuildContext context) {
    final isPass      = item.status == MarkStatus.pass;
    final statusColor = isPass ? AppColors.passGreen : AppColors.failRed;
    final statusBg    = isPass ? AppColors.passBg    : AppColors.failBg;

    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Icon pill
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.08),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(item.icon, size: 19, color: accent),
          ),
          const SizedBox(width: 12),

          // Label + date
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.date,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Score only — Pass/Fail label removed
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: statusBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: statusColor.withOpacity(0.25), width: 1,
              ),
            ),
            child: Text(
              item.score,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: statusColor,
                letterSpacing: -0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}