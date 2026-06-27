import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled2/BatchAdvisors.dart';
import 'package:untitled2/CampusF&T(Teachers).dart';
import 'package:untitled2/HODs.dart';
import 'package:untitled2/CampusF&T(Teachers).dart';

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
}

// ─── Office Item Model ────────────────────────────────────────────────────────

class OfficeItem {
  final String   label;
  final String   subtitle;
  final IconData icon;
  final Color    accent;
  final VoidCallback? onTap;

  const OfficeItem({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.onTap,
  });
}

// ─── Offices Directory Screen ─────────────────────────────────────────────────

class CampusFacultyTeachers extends StatelessWidget {
  const CampusFacultyTeachers({super.key});

  @override
  Widget build(BuildContext context) {
    final List<OfficeItem> items = [
      OfficeItem(
        label:    'Director',
        subtitle: 'Office of the Director',
        icon:     Icons.account_balance_rounded,
        accent:   const Color(0xFF0AADA3),   // teal — matches original #009D95
      ),
      OfficeItem(
        label:    'HODs',
        subtitle: 'Heads of Departments',
        icon:     Icons.school_rounded,
        accent:   const Color(0xFFE0515F),
        onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => const HodsScreen(),
    ),
    );
    },
    ),
      OfficeItem(
        label:    'Teachers',
        subtitle: 'Faculty offices',
        icon:     Icons.groups_2_rounded,
        accent:   const Color(0xFF5B6494),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PHDandTeachersScreen(),
            ),
          );
        },
      ),
      OfficeItem(
        label:    'Batch Advisors',
        subtitle: 'Student advisory',
        icon:     Icons.support_agent_rounded,
        accent:   const Color(0xFF2E9CDB),
    onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => const BatchAdvisorsScreen(),
    ),
    );
    },
    ),

    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Header gradient band ──────────────────────────────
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
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.4,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Campus administrative offices',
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
                          '${items.length} Offices',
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

                const SizedBox(height: 28),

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

                const SizedBox(height: 16),

                // 2×2 Grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:  2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing:  14,
                      childAspectRatio: 1.18,
                    ),
                    itemCount: items.length,
                    itemBuilder: (_, i) => _OfficeCard(item: items[i]),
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

// ─── Office Card ──────────────────────────────────────────────────────────────

class _OfficeCard extends StatefulWidget {
  final OfficeItem item;
  const _OfficeCard({required this.item});

  @override
  State<_OfficeCard> createState() => _OfficeCardState();
}

class _OfficeCardState extends State<_OfficeCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.item.accent;

    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapUp:     (_) {
        setState(() => _pressed = false);
        widget.item.onTap?.call();
      },
      onTapCancel: ()  => setState(() => _pressed = false),
      child: AnimatedScale(
        scale:    _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve:    Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color:  AppColors.shadowColor.withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:  MainAxisAlignment.spaceBetween,
            children: [
              // Icon pill
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color:         accent.withOpacity(0.11),
                  borderRadius:  BorderRadius.circular(13),
                ),
                child: Icon(widget.item.icon, size: 24, color: accent),
              ),

              // Label + arrow row
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item.label,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                            letterSpacing: -0.2,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          widget.item.subtitle,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textSecondary.withOpacity(0.75),
                            fontWeight: FontWeight.w400,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (widget.item.onTap != null)
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: AppColors.textSecondary.withOpacity(0.5),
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