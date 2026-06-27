import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const LecturerFacultyScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────

class FacultyMember {
  final String name;
  final String department;
  final String designation;
  final String email;

  const FacultyMember({
    required this.name,
    required this.department,
    required this.designation,
    required this.email,
  });
}

// ── Lecturer Data ─────────────────────────────────────────────────────────────
const List<FacultyMember> lecturerData = [
  FacultyMember(
    name: 'Mr. Bilal Shabir Qaisar',
    department: 'Computer Science',
    designation: 'Lecturer',
    email: 'bilal.shabir@university.edu',
  ),
  FacultyMember(
    name: 'Ms. Ayesha Tariq',
    department: 'Software Engineering',
    designation: 'Lecturer',
    email: 'ayesha.tariq@university.edu',
  ),
  FacultyMember(
    name: 'Mr. Hassan Raza',
    department: 'Electrical Engineering',
    designation: 'Lecturer',
    email: 'hassan.raza@university.edu',
  ),
  FacultyMember(
    name: 'Ms. Sana Malik',
    department: 'Computer Science',
    designation: 'Lecturer',
    email: 'sana.malik@university.edu',
  ),
  FacultyMember(
    name: 'Mr. Ali Shahzad',
    department: 'Mechanical Engineering',
    designation: 'Lecturer',
    email: 'ali.shahzad@university.edu',
  ),
  FacultyMember(
    name: 'Ms. Zara Noor',
    department: 'Business Administration',
    designation: 'Lecturer',
    email: 'zara.noor@university.edu',
  ),
  FacultyMember(
    name: 'Mr. Usman Ghani',
    department: 'Mathematics',
    designation: 'Lecturer',
    email: 'usman.ghani@university.edu',
  ),
  FacultyMember(
    name: 'Ms. Hina Baig',
    department: 'Physics',
    designation: 'Lecturer',
    email: 'hina.baig@university.edu',
  ),
  FacultyMember(
    name: 'Mr. Fahad Iqbal',
    department: 'Computer Science',
    designation: 'Senior Lecturer',
    email: 'fahad.iqbal@university.edu',
  ),
  FacultyMember(
    name: 'Ms. Nadia Hussain',
    department: 'Chemistry',
    designation: 'Lecturer',
    email: 'nadia.hussain@university.edu',
  ),
];

// ── PhD Faculty Data ──────────────────────────────────────────────────────────
const List<FacultyMember> phdFacultyData = [
  FacultyMember(
    name: 'Dr. Ahmed Shabir Qaisar',
    department: 'Computer Science',
    designation: 'Associate Professor',
    email: 'dr.ahmed.shabir@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Bilal Mehmood',
    department: 'Electrical Engineering',
    designation: 'Professor',
    email: 'dr.bilal.mehmood@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Sara Khan',
    department: 'Software Engineering',
    designation: 'Assistant Professor',
    email: 'dr.sara.khan@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Imran Aslam',
    department: 'Mechanical Engineering',
    designation: 'Professor',
    email: 'dr.imran.aslam@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Farah Zia',
    department: 'Mathematics',
    designation: 'Associate Professor',
    email: 'dr.farah.zia@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Khalid Rehman',
    department: 'Physics',
    designation: 'Professor',
    email: 'dr.khalid.rehman@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Amna Siddiqui',
    department: 'Computer Science',
    designation: 'Assistant Professor',
    email: 'dr.amna.siddiqui@university.edu',
  ),
  FacultyMember(
    name: 'Dr. Tariq Mahmood',
    department: 'Business Administration',
    designation: 'Associate Professor',
    email: 'dr.tariq.mahmood@university.edu',
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// LECTURER FACULTY SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class LecturerFacultyScreen extends StatefulWidget {
  const LecturerFacultyScreen({super.key});

  @override
  State<LecturerFacultyScreen> createState() => _LecturerFacultyScreenState();
}

class _LecturerFacultyScreenState extends State<LecturerFacultyScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<FacultyMember> _filtered = lecturerData;

  void _onSearch(String query) {
    setState(() {
      _filtered = lecturerData
          .where((f) =>
      f.name.toLowerCase().contains(query.toLowerCase()) ||
          f.department.toLowerCase().contains(query.toLowerCase()))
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
      backgroundColor: const Color(0xFFF0F2FA),
      body: Column(
        children: [
          _FacultyHeader(
            title: 'Lecturers',
            subtitle: 'Teaching faculty directory',
            count: '${lecturerData.length} Members',
            iconBgColor: const Color(0xFFE8F5E9),
            iconColor: const Color(0xFF2E7D32),
            icon: Icons.school_rounded,
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: _SearchBar(
              controller: _searchController,
              onChanged: _onSearch,
              hint: 'Search by teacher or department',
            ),
          ),
          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                Text(
                  '${_filtered.length} result${_filtered.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A85A3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: _filtered.isEmpty
                ? const _EmptyState(message: 'No lecturers found')
                : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _FacultyCard(member: _filtered[index]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PHD FACULTY SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class PhDFacultyScreen extends StatefulWidget {
  const PhDFacultyScreen({super.key});

  @override
  State<PhDFacultyScreen> createState() => _PhDFacultyScreenState();
}

class _PhDFacultyScreenState extends State<PhDFacultyScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<FacultyMember> _filtered = phdFacultyData;

  void _onSearch(String query) {
    setState(() {
      _filtered = phdFacultyData
          .where((f) =>
      f.name.toLowerCase().contains(query.toLowerCase()) ||
          f.department.toLowerCase().contains(query.toLowerCase()))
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
      backgroundColor: const Color(0xFFF0F2FA),
      body: Column(
        children: [
          _FacultyHeader(
            title: 'PhD Faculty',
            subtitle: 'Doctoral researchers directory',
            count: '${phdFacultyData.length} Members',
            iconBgColor: const Color(0xFFFCE4EC),
            iconColor: const Color(0xFFC62828),
            icon: Icons.workspace_premium_rounded,
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: _SearchBar(
              controller: _searchController,
              onChanged: _onSearch,
              hint: 'Search by teacher or department',
            ),
          ),
          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                Text(
                  '${_filtered.length} result${_filtered.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A85A3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: _filtered.isEmpty
                ? const _EmptyState(message: 'No PhD faculty found')
                : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _FacultyCard(member: _filtered[index], isPhd: true),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

/// Gradient header shared by both faculty screens
class _FacultyHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String count;
  final Color iconBgColor;
  final Color iconColor;
  final IconData icon;

  const _FacultyHeader({
    required this.title,
    required this.subtitle,
    required this.count,
    required this.iconBgColor,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: topPadding + 12,
        bottom: 28,
        left: 16,
        right: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3D5AF1), Color(0xFF5B73F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button & badge row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.20),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.chevron_left_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  count,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              // Icon bubble
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.20),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Search bar
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String hint;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF1A2152),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFFADB5CC),
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF3D5AF1),
            size: 22,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
            onTap: () {
              controller.clear();
              onChanged('');
            },
            child: const Icon(
              Icons.close_rounded,
              color: Color(0xFFADB5CC),
              size: 20,
            ),
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}

/// Faculty list card — arrow icon removed
class _FacultyCard extends StatelessWidget {
  final FacultyMember member;
  final bool isPhd;

  const _FacultyCard({required this.member, this.isPhd = false});

  @override
  Widget build(BuildContext context) {
    // Initials avatar
    final parts = member.name
        .replaceAll('Dr.', '')
        .replaceAll('Mr.', '')
        .replaceAll('Ms.', '')
        .trim()
        .split(' ');
    final initials = parts.length >= 2
        ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
        : parts[0][0].toUpperCase();

    final avatarColor =
    isPhd ? const Color(0xFFC62828) : const Color(0xFF3D5AF1);
    final avatarBg =
    isPhd ? const Color(0xFFFCE4EC) : const Color(0xFFE8EAFD);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: avatarBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      initials,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: avatarColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A2152),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        member.department,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A85A3),
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      // Designation chip
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: avatarBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          member.designation,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: avatarColor,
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
      ),
    );
  }
}

/// Empty state
class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EAFD),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.person_search_rounded,
              color: Color(0xFF3D5AF1),
              size: 36,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2152),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different search term',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF7A85A3),
            ),
          ),
        ],
      ),
    );
  }
}