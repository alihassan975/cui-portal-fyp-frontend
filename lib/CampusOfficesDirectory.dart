import 'package:flutter/material.dart';
import 'package:untitled2/OfficeDirectoryAdministrative.dart';
import 'package:untitled2/OfficeDirectoryFaculty.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offices Directory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const OfficeFolder(),
    );
  }
}

// ─── Colors ───────────────────────────────────────────────────────────────────

const Color kPrimaryBlue = Color(0xFF3D5AFE);
const Color kDeepBlue    = Color(0xFF3949AB);
const Color kBgLavender  = Color(0xFFEEF0F8);
const Color kCardWhite   = Color(0xFFFFFFFF);
const Color kTextDark    = Color(0xFF1A1A2E);
const Color kTextMedium  = Color(0xFF4A4A6A);
const Color kTextLight   = Color(0xFF8888AA);

const List<Color> kAccents = [
  Color(0xFFFF7043),
  Color(0xFF00BFA5),
  Color(0xFF7C4DFF),
  Color(0xFF448AFF),
  Color(0xFFE91E8C),
  Color(0xFF43A047),
];

// ─── Folder Data Model ────────────────────────────────────────────────────────

class FolderItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;

  const FolderItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
  });
}

// ─── OfficeFolder Screen ──────────────────────────────────────────────────────

class OfficeFolder extends StatelessWidget {
  const OfficeFolder({super.key});

  @override
  Widget build(BuildContext context) {
    const folders = [
      FolderItem(
        title: 'Faculty\nOffices',
        subtitle: 'Academic staff &\ndepartment offices',
        icon: Icons.school_rounded,
        accent: Color(0xFFFF7043),
      ),
      FolderItem(
        title: 'Administrative\nOffices',
        subtitle: 'Admin, accounts &\nregistrar offices',
        icon: Icons.business_center_rounded,
        accent: Color(0xFF00BFA5),
      ),
    ];

    return Scaffold(
      backgroundColor: kBgLavender,
      body: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────────
          _OfficesHeader(onBack: () => Navigator.maybePop(context)),

          // ── Content ─────────────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionLabel(label: 'Select a Directory'),
                  const SizedBox(height: 20),

                  // ── Side-by-side folder cards ────────────────────────
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _FolderCard(folder: folders[0]),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _FolderCard(folder: folders[1]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Header ───────────────────────────────────────────────────────────────────

class _OfficesHeader extends StatelessWidget {
  final VoidCallback onBack;
  const _OfficesHeader({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3949AB), Color(0xFF3D5AFE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft:  Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onBack,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  Stack(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Campus Portal',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Offices Directory',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'University Directory',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: kTextDark,
      ),
    );
  }
}

// ─── Folder Card ──────────────────────────────────────────────────────────────

class _FolderCard extends StatelessWidget {
  final FolderItem folder;
  const _FolderCard({required this.folder});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (folder.title.contains('Faculty')) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FacultyDirectoryScreen(),
            ),
          );
        }
        else if (folder.title.contains('Administrative')) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const OfficesDirectoryScreen(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 18,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Tinted top strip with icon ───────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: folder.accent.withOpacity(0.09),
                borderRadius: const BorderRadius.only(
                  topLeft:  Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 26),
              child: Center(
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: folder.accent,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: folder.accent.withOpacity(0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(folder.icon, color: Colors.white, size: 28),
                ),
              ),
            ),

            // ── Title / subtitle / arrow ─────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      folder.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: kTextDark,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      folder.subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: kTextLight,
                        height: 1.45,
                      ),
                    ),
                    const Spacer(),

                    // Arrow pill
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: folder.accent.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 13,
                          color: folder.accent,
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
    );
  }
}