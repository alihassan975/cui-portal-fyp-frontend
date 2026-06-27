import 'package:flutter/material.dart';
import 'package:untitled2/ShuttleDEtailScreen.dart';
import 'package:untitled2/Shuttlefromuni.dart';
import 'package:untitled2/TransportScreen.dart';
import 'package:untitled2/shuttleFromUniToUni.dart';

// void main() {
//   runApp(const TransportApp());
// }

// ─────────────────────────────────────────
// APP COLORS — shared design system
// ─────────────────────────────────────────

class AppColors {
  static const Color headerGradientStart = Color(0xFF2B3FD0);
  static const Color headerGradientEnd   = Color(0xFF3B4FD8);

  static const Color tealDark  = Color(0xFF0D4744);
  static const Color tealLight = Color(0xFF13B2AA);
  static const Color tealBg    = Color(0xFFE0F7F6);

  static const Color indigoDark  = Color(0xFF1B2FA8);
  static const Color indigoLight = Color(0xFF5B6FE8);
  static const Color indigoBg    = Color(0xFFEEF0FC);

  static const Color scaffoldBg  = Color(0xFFEEF0F7);
  static const Color cardBg      = Colors.white;
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textMuted   = Color(0xFF8A8FAA);
  static const Color accentBar   = Color(0xFF3B4FD8);
  static const Color arrowGrey   = Color(0xFFAAAAAA);
}

// ─────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────

class TransportApp extends StatelessWidget {
  const TransportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transport',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.scaffoldBg,
      ),
      home: const TransportScreen(),
    );
  }
}

// ─────────────────────────────────────────
// TRANSPORT OPTION MODEL
// ─────────────────────────────────────────

class TransportOption {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const TransportOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}

// ─────────────────────────────────────────
// TRANSPORT SCREEN
// ─────────────────────────────────────────

class TransportScreen extends StatelessWidget {
  const TransportScreen({super.key});

  static final List<TransportOption> _options = const [
    TransportOption(
      title: 'Planned Routes',
      subtitle: 'View all bus routes',
      icon: Icons.map_rounded,
      iconColor: AppColors.tealLight,
      iconBg: AppColors.tealBg,
    ),
    TransportOption(
      title: 'Shuttle Schedule',
      subtitle: 'Check timings & stops',
      icon: Icons.directions_bus_rounded,
      iconColor: AppColors.indigoLight,
      iconBg: AppColors.indigoBg,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // ✅ PopScope wraps entire screen — intercepts Android back gesture too
    return PopScope(
      // canPop: false prevents the screen from being popped when it's the root.
      // If this screen was pushed by another screen, canPop = true allows it.
      canPop: Navigator.canPop(context),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBg,
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -28),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.scaffoldBg,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      const _SectionLabel(label: 'QUICK ACCESS'),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: _TransportCard(option: _options[0]),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _TransportCard(option: _options[1]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    // ✅ Key fix: check canPop once, use it to decide button visibility + behavior
    final bool canGoBack = Navigator.canPop(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        bottom: 52,
        left: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.headerGradientStart, AppColors.headerGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circle — large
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
          // Decorative circle — small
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Back button — only functional when there's a screen to go back to
              GestureDetector(
                onTap: canGoBack ? () => Navigator.pop(context) : null,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(
                      canGoBack ? 0.18 : 0.08, // dimmed when no back route
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: Colors.white.withOpacity(
                      canGoBack ? 1.0 : 0.35, // dimmed icon when no back route
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transport',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Campus transport services',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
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
                  '2 Options',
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
// SECTION LABEL
// ─────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 14,
            decoration: BoxDecoration(
              color: AppColors.accentBar,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// TRANSPORT CARD
// ─────────────────────────────────────────

class _TransportCard extends StatefulWidget {
  final TransportOption option;
  const _TransportCard({required this.option});

  @override
  State<_TransportCard> createState() => _TransportCardState();
}

class _TransportCardState extends State<_TransportCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final opt = widget.option;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        if (widget.option.title == 'Planned Routes') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TransportPlan(),
            ),
          );
        } else if (widget.option.title == 'Shuttle Schedule') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ShuttleScheduleScreen(),
            ),
          );
        }
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          height: 164,
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.accentBar.withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.fromLTRB(16, 18, 12, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: opt.iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(opt.icon, color: opt.iconColor, size: 26),
              ),
              const Spacer(),
              Text(
                opt.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.1,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      opt.subtitle,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: AppColors.arrowGrey,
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