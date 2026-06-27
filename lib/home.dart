import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled2/CampusPortal.dart';
import 'package:untitled2/ShuttleDEtailScreen.dart';
import 'package:untitled2/SupportsWeek.dart';
import 'package:untitled2/TransportScreen.dart';
import 'package:untitled2/TransportServiceDetail.dart';
import 'package:untitled2/freeslots.dart';
import 'package:untitled2/loginPage.dart';
import 'package:untitled2/main.dart';
import 'package:untitled2/TransportScreen.dart';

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

  static const Color accentTeal    = Color(0xFF00B8A9);
  static const Color accentBlue    = Color(0xFF4D8FFF);
  static const Color accentGold    = Color(0xFFFFC045);
  static const Color accentRose    = Color(0xFFFF5C72);
  static const Color accentViolet  = Color(0xFF9B7FFF);
}

// ─── Menu Item Model ──────────────────────────────────────────────────────────

class _MenuItem {
  final String label;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.onTap,
  });
}

// ─── Login / Welcome Screen ───────────────────────────────────────────────────

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_MenuItem> items = [
      _MenuItem(
        label: 'Student Portal',
        subtitle: 'Grades & results',
        icon: Icons.person_rounded,
        accent: AppColors.accentTeal,
        onTap: () => Navigator.push(context,
            _fade(const LoginScreen())),
      ),
      _MenuItem(
        label: 'Time Table',
        subtitle: 'Weekly schedule',
        icon: Icons.calendar_view_week_rounded,
        accent: AppColors.accentBlue,
        onTap: () => Navigator.push(context,
            _fade(const ScheduleScreen())),
      ),
      _MenuItem(
        label: 'Teachers',
        subtitle: 'Faculty directory',
        icon: Icons.groups_2_rounded,
        accent: AppColors.accentGold,
      ),
      _MenuItem(
        label: 'Free Slots',
        subtitle: 'Available rooms',
        icon: Icons.event_available_rounded,
        accent: AppColors.accentRose,
        onTap: () => Navigator.push(context,
            _fade(const FreeSlotsScreen())),
      ),
      _MenuItem(
        label: 'Campus Hub',
        subtitle: 'Explore campus',
        icon: Icons.location_city_rounded,
        accent: AppColors.accentViolet,
        onTap: () => Navigator.push(context,
            _fade(const CampusPortalScreen())),
      ),
      _MenuItem(
        label: 'Transport Service',
        subtitle: 'Schedule',
        icon: Icons.directions_bus,
        accent: AppColors.accentTeal,
        onTap: () => Navigator.push(context,
            _fade(const TransportApp())),
      ),
      _MenuItem(
        label: 'Supports Week',
        subtitle: 'Schedule',
        icon: Icons.sports,
        accent: AppColors.accentGold,
        onTap: () => Navigator.push(context,
            _fade(const SportsWeekScreen())),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Gradient header band ────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 260,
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

          // Decorative circles
          Positioned(
            top: -40, right: -40,
            child: Container(
              width: 180, height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            top: 60, right: 50,
            child: Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),

          // ── Main content ────────────────────────────────────
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top header row ───────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Welcome text
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Welcome!',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -0.8,
                                height: 1.1,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'COMSATS University Islamabad',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // University logo
                      Container(
                        width: 66, height: 66,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.4),
                              blurRadius: 16,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/COMSATS_new_logo.jpg',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.gradientStart,
                                    AppColors.accentTeal,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: const Icon(Icons.school_rounded,
                                  color: Colors.white, size: 32),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ── Student Portal banner card ───────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: _PortalBannerCard(),
                ),

                const SizedBox(height: 28),

                // ── Section label ────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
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
                      const Text(
                        'QUICK ACCESS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                          letterSpacing: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ── Grid ─────────────────────────────────────
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _MenuGrid(items: items),
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Page Transition ──────────────────────────────────────────────────────────

PageRouteBuilder _fade(Widget page) => PageRouteBuilder(
  pageBuilder: (_, a, __) => page,
  transitionsBuilder: (_, animation, __, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
    child: child,
  ),
  transitionDuration: const Duration(milliseconds: 280),
);

// ─── Portal Banner Card ───────────────────────────────────────────────────────

class _PortalBannerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.09),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.school_rounded,
              size: 22,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Student Portal',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Access your academic profile',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Arrow
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withOpacity(0.08),
            ),
            child: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Menu Grid ────────────────────────────────────────────────────────────────

class _MenuGrid extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    // 2 columns; last item (5th) centred alone
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardW = (constraints.maxWidth - 14) / 2;
        final rows  = <Widget>[];

        for (int i = 0; i < items.length; i += 2) {
          final isLast     = i + 1 >= items.length;
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: cardW,
                    child: _MenuCard(item: items[i]),
                  ),
                  if (!isLast) ...[
                    const SizedBox(width: 14),
                    SizedBox(
                      width: cardW,
                      child: _MenuCard(item: items[i + 1]),
                    ),
                  ] else ...[
                    // Phantom spacer — keeps lone card left-aligned
                    const SizedBox(width: 14),
                    SizedBox(width: cardW),
                  ],
                ],
              ),
            ),
          );
        }

        // Centre the last row if odd number of items
        final lastItem = items.last;
        if (items.length.isOdd) {
          rows.removeLast();
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Center(
                child: SizedBox(
                  width: cardW,
                  child: _MenuCard(item: lastItem),
                ),
              ),
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: rows,
          ),
        );
      },
    );
  }
}

// ─── Menu Card ────────────────────────────────────────────────────────────────

class _MenuCard extends StatefulWidget {
  final _MenuItem item;
  const _MenuCard({required this.item});

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.item.accent;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.item.onTap?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.all(16),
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
              // Icon pill
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.11),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(widget.item.icon, size: 24, color: accent),
              ),
              const SizedBox(height: 14),

              // Label
              Text(
                widget.item.label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.1,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 3),

              // Subtitle
              Text(
                widget.item.subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary.withOpacity(0.7),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}