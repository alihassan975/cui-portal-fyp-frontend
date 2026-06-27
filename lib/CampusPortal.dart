import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled2/CampusFaculty&Teachers.dart';
import 'package:untitled2/CampusLabsDirectory.dart';
import 'package:untitled2/CampusClassRooms.dart';

import 'package:untitled2/CampusOfficesDirectory.dart';
import 'package:untitled2/OfficeDirectoryFaculty.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
      ),
      home: const CampusPortalScreen(),
    );
  }
}

// ─── Unified Design System ────────────────────────────────────────────────────

abstract class AppColors {
  // Primary palette — deep indigo-blue
  static const Color primary        = Color(0xFF2E4BDB);
  static const Color primaryLight   = Color(0xFF4D6AFF);
  static const Color primaryDark    = Color(0xFF1A33B0);

  // Gradient stops
  static const Color gradientStart  = Color(0xFF1C3FD4);
  static const Color gradientEnd    = Color(0xFF3A5CE8);

  // Backgrounds
  static const Color scaffoldBg     = Color(0xFFF0F3FF);
  static const Color cardBg         = Color(0xFFFFFFFF);
  static const Color surfaceAlt     = Color(0xFFECEFF9);

  // Text
  static const Color textPrimary    = Color(0xFF0D1236);
  static const Color textSecondary  = Color(0xFF5B6494);
  static const Color textOnPrimary  = Color(0xFFFFFFFF);

  // Accent icons (per category)
  static const Color accentRooms    = Color(0xFFFF8C42);   // warm orange
  static const Color accentLabs     = Color(0xFF00B8A9);   // teal
  static const Color accentFaculty  = Color(0xFF9B59B6);   // violet
  static const Color accentOffices  = Color(0xFF2EAADC);   // sky
  static const Color accentLibrary  = Color(0xFFE8505B);   // rose
  static const Color accentStats    = Color(0xFF27AE60);   // green

  // Borders & shadows
  static const Color border         = Color(0xFFDDE2F5);
  static const Color shadowColor    = Color(0xFF1C3FD4);
}

abstract class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.textOnPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textOnPrimary,
    letterSpacing: 0.1,
    height: 1.4,
  );

  static const TextStyle cardLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.1,
    height: 1.35,
  );

  static const TextStyle badge = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    letterSpacing: 0.3,
  );
}

// ─── Directory Item Model ─────────────────────────────────────────────────────

class DirectoryItem {
  final String label;
  final IconData icon;
  final Color accentColor;
  final VoidCallback? onTap;

  const DirectoryItem({
    required this.label,
    required this.icon,
    required this.accentColor,
    this.onTap,
  });
}

// ─── Campus Directory Screen ──────────────────────────────────────────────────

class CampusPortalScreen extends StatelessWidget {
  const CampusPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<DirectoryItem> items = [
      DirectoryItem(
        label: 'Class\nRooms',
        icon: Icons.door_front_door_rounded,
        accentColor: AppColors.accentRooms,
        onTap: () => Navigator.push(context,
            _fadeRoute(const CampusClassRooms())),
      ),
      DirectoryItem(
        label: 'Labs\nDirectory',
        icon: Icons.science_rounded,
        accentColor: AppColors.accentLabs,
        onTap: () => Navigator.push(context,
            _fadeRoute(const LabsDirectoryScreen())),
      ),
      DirectoryItem(
        label: 'Faculty &\nTeachers',
        icon: Icons.groups_2_rounded,
        accentColor: AppColors.accentFaculty,
        onTap: () => Navigator.push(context,
            _fadeRoute(const CampusFacultyTeachers())),
      ),
      DirectoryItem(
        label: 'Offices\nDirectory',
        icon: Icons.business_rounded,
        accentColor: AppColors.accentOffices,
        onTap: () => Navigator.push(context,
            _fadeRoute(const OfficeFolder())),
      ),
      DirectoryItem(
        label: 'Library\nSystem',
        icon: Icons.auto_stories_rounded,
        accentColor: AppColors.accentLibrary,
      ),
      DirectoryItem(
        label: 'Statistics',
        icon: Icons.bar_chart_rounded,
        accentColor: AppColors.accentStats,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Background header gradient ────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 260,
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

          // ── Decorative circles ───────────────────────────────
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            top: 60,
            right: 40,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),

          // ── Main content ─────────────────────────────────────
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 18),

                  // Top bar
                  Row(
                    children: [
                      // Avatar
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.4), width: 1.5),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.white, size: 22),
                      ),
                      const Spacer(),
                      // Notification bell
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(Icons.notifications_none_rounded,
                                color: Colors.white, size: 22),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF6B6B),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AppColors.gradientEnd, width: 1.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // Greeting
                  const Text('Welcome back,', style: AppTextStyles.subtitle),
                  const SizedBox(height: 2),
                  const Text('Campus Portal', style: AppTextStyles.heading1),

                  const SizedBox(height: 6),

                  // University name tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'University Directory',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Section header
                  Row(
                    children: [
                      const Text('Quick Access', style: AppTextStyles.heading2),
                      const Spacer(),
                      Text(
                        '${items.length} modules',
                        style: AppTextStyles.badge,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Grid
                  Expanded(
                    child: _DirectoryGrid(items: items),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Page Transition ──────────────────────────────────────────────────────────

PageRouteBuilder _fadeRoute(Widget page) => PageRouteBuilder(
  pageBuilder: (_, a, __) => page,
  transitionsBuilder: (_, animation, __, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
    child: child,
  ),
  transitionDuration: const Duration(milliseconds: 280),
);

// ─── Directory Grid ───────────────────────────────────────────────────────────

class _DirectoryGrid extends StatelessWidget {
  final List<DirectoryItem> items;

  const _DirectoryGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.18,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => _DirectoryCard(item: items[i]),
    );
  }
}

// ─── Directory Card ───────────────────────────────────────────────────────────

class _DirectoryCard extends StatefulWidget {
  final DirectoryItem item;

  const _DirectoryCard({required this.item});

  @override
  State<_DirectoryCard> createState() => _DirectoryCardState();
}

class _DirectoryCardState extends State<_DirectoryCard>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.item.onTap?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon container
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: widget.item.accentColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  widget.item.icon,
                  size: 24,
                  color: widget.item.accentColor,
                ),
              ),

              // Label + arrow
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      widget.item.label,
                      style: AppTextStyles.cardLabel,
                    ),
                  ),
                  if (widget.item.onTap != null)
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: AppColors.textSecondary.withOpacity(0.6),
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