import 'package:flutter/material.dart';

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
      home: const OfficesDirectoryScreen(),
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

// ─── Data Model ───────────────────────────────────────────────────────────────

class OfficeData {
  final String name;
  final String block;
  final String floor;
  final String contact;

  const OfficeData({
    required this.name,
    required this.block,
    required this.floor,
    required this.contact,
  });
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────

const List<OfficeData> _allOffices = [
  OfficeData(
    name: 'Admission Office',
    block: 'A Block',
    floor: '1st Floor',
    contact: '+92 300 1234567',
  ),
  OfficeData(
    name: 'Exam Office',
    block: 'B Block',
    floor: 'Ground Floor',
    contact: '+92 311 9876543',
  ),
  OfficeData(
    name: 'Accounts Office',
    block: 'Admin Block',
    floor: '2nd Floor',
    contact: '+92 322 7654321',
  ),
  OfficeData(
    name: 'Registrar Office',
    block: 'C Block',
    floor: '1st Floor',
    contact: '+92 333 4561230',
  ),
  OfficeData(
    name: 'Student Affairs',
    block: 'Main Block',
    floor: 'Ground Floor',
    contact: '+92 344 6789012',
  ),
  OfficeData(
    name: 'IT Support Office',
    block: 'D Block',
    floor: '3rd Floor',
    contact: '+92 355 3210987',
  ),
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class OfficesDirectoryScreen extends StatefulWidget {
  const OfficesDirectoryScreen({super.key});

  @override
  State<OfficesDirectoryScreen> createState() => _OfficesDirectoryScreenState();
}

class _OfficesDirectoryScreenState extends State<OfficesDirectoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<OfficeData> _filtered = List.of(_allOffices);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? List.of(_allOffices)
          : _allOffices
          .where((o) =>
      o.name.toLowerCase().contains(q) ||
          o.block.toLowerCase().contains(q) ||
          o.floor.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLavender,
      body: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────────
          _OfficesHeader(onBack: () => Navigator.maybePop(context)),

          // ── Content ─────────────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                // Search bar
                _SearchBar(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                ),
                const SizedBox(height: 20),

                // Results count
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    '${_filtered.length} office${_filtered.length != 1 ? 's' : ''} found',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: kTextLight,
                    ),
                  ),
                ),

                // Office cards
                if (_filtered.isEmpty)
                  const _EmptyState()
                else
                  ..._filtered.asMap().entries.map(
                        (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: OfficeCard(
                        office: e.value,
                        accentColor: kAccents[e.key % kAccents.length],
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
          bottomLeft: Radius.circular(32),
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
              // Top row: back + bell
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
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white, size: 20),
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
                        child: const Icon(Icons.notifications_outlined,
                            color: Colors.white, size: 24),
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
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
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

// ─── Search Bar ───────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.search_rounded,
              size: 22, color: kPrimaryBlue.withOpacity(0.7)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: kTextDark,
              ),
              decoration: const InputDecoration(
                hintText: 'Search offices, blocks...',
                hintStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: kTextLight,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Office Card ──────────────────────────────────────────────────────────────

class OfficeCard extends StatelessWidget {
  final OfficeData office;
  final Color accentColor;

  const OfficeCard({
    super.key,
    required this.office,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Accent side strip + icon ───────────────────────────────────
          Container(
            width: 72,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.10),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
            alignment: Alignment.center,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.business_rounded,
                  color: Colors.white, size: 22),
            ),
          ),

          // ── Card content ───────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Office name
                  Text(
                    office.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: kTextDark,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Location row
                  _InfoRow(
                    icon: Icons.location_on_rounded,
                    iconColor: accentColor,
                    label: '${office.block} — ${office.floor}',
                  ),
                  const SizedBox(height: 8),

                  // Contact row
                  _InfoRow(
                    icon: Icons.phone_rounded,
                    iconColor: accentColor,
                    label: office.contact,
                  ),
                ],
              ),
            ),
          ),

          // ── Chevron ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(top: 20, right: 14),
            child: Icon(Icons.chevron_right_rounded,
                color: kTextLight.withOpacity(0.6), size: 22),
          ),
        ],
      ),
    );
  }
}

// ─── Info Row ─────────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 15, color: iconColor),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: kTextMedium,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: kPrimaryBlue.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.search_off_rounded,
                size: 40, color: kPrimaryBlue.withOpacity(0.4)),
          ),
          const SizedBox(height: 16),
          const Text(
            'No offices found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kTextMedium,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Try a different search term',
            style: TextStyle(fontSize: 13, color: kTextLight),
          ),
        ],
      ),
    );
  }
}