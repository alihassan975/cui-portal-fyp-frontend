import 'package:flutter/material.dart';
import 'package:untitled2/BatchAdvisors.dart';
import 'package:untitled2/CampusPortal.dart';
import 'package:untitled2/CampusLabsDirectory.dart';
import 'package:untitled2/CampusFaculty&Teachers.dart';
import 'package:untitled2/CampusF&T(Teachers).dart';
import 'package:untitled2/HODs.dart';
import 'package:untitled2/OfficeDirectoryAdministrative.dart';
import 'package:untitled2/CampusF&T(Teachers).dart';
import 'package:untitled2/Rooms.dart';
import 'package:untitled2/ShuttleDEtailScreen.dart';
import 'package:untitled2/Shuttlefromuni.dart';
import 'package:untitled2/SupportsWeek.dart';
import 'package:untitled2/TransportScreen.dart';
import 'package:untitled2/attendance.dart';
import 'package:untitled2/RegisteredCourses.dart';
import 'package:untitled2/freeslots.dart';
import 'package:untitled2/home.dart';
import 'package:untitled2/loginPage.dart';
import 'package:untitled2/marks.dart';
import 'package:untitled2/CourseDetailScreen.dart';
import 'package:untitled2/CampusOfficesDirectory.dart';
import 'package:untitled2/CampusT&F(T-Lec&Phd).dart';
import 'package:untitled2/shuttleFromUniToUni.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Class Schedule',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3D5AFE)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

// ─── Data Model ───────────────────────────────────────────────────────────────

class ClassSchedule {
  final int period;
  final String subject;
  final String teacher;
  final String room;
  final String startTime;
  final String endTime;
  final String duration;

  const ClassSchedule({
    required this.period,
    required this.subject,
    required this.teacher,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.duration,
  });

  factory ClassSchedule.fromMap(Map<String, dynamic> map) => ClassSchedule(
    period: map['period'] as int,
    subject: map['subject'] as String,
    teacher: map['teacher'] as String,
    room: map['room'] as String,
    startTime: map['startTime'] as String,
    endTime: map['endTime'] as String,
    duration: map['duration'] as String,
  );
}

// ─── Color Constants ──────────────────────────────────────────────────────────

const Color kPrimaryBlue    = Color(0xFF3D5AFE);
const Color kDeepBlue       = Color(0xFF2A3EB1);
const Color kHeaderBlue     = Color(0xFF3949AB);
const Color kAccentBlue     = Color(0xFF5C6BC0);
const Color kBgLavender     = Color(0xFFEEF0F8);
const Color kCardWhite      = Color(0xFFFFFFFF);
const Color kTextDark       = Color(0xFF1A1A2E);
const Color kTextMedium     = Color(0xFF4A4A6A);
const Color kTextLight      = Color(0xFF8888AA);
const Color kOrange         = Color(0xFFFF7043);
const Color kTeal           = Color(0xFF00BFA5);
const Color kPurple         = Color(0xFF7C4DFF);
const Color kBlueAccent     = Color(0xFF448AFF);
const Color kPink           = Color(0xFFE91E8C);
const Color kGreen          = Color(0xFF43A047);

// ─── Constants ────────────────────────────────────────────────────────────────

const List<String> days = ['mon', 'tue', 'wed', 'thu', 'fri'];

const Map<String, String> dayKeyToFull = {
  'mon': 'Monday',
  'tue': 'Tuesday',
  'wed': 'Wednesday',
  'thu': 'Thursday',
  'fri': 'Friday',
};

// ─── Multi-Section Timetable Data ─────────────────────────────────────────────

const Map<String, Map<String, List<Map<String, dynamic>>>> sectionTimetables = {

  'SP23-BCS-7C': {
    'Monday': [],
    'Tuesday': [
      {'period': 1, 'subject': 'Human Resource Management',  'teacher': 'Mr. Usman Tariq',        'room': 'D-6 (61)',    'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Machine Learning',           'teacher': 'Mr. Bilal Shabir Qaisar', 'room': 'D-7 (55)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'HCI (LAB)',                  'teacher': 'Mam Wajeeha',             'room': 'B-12 (72)',  'startTime': '1:40 PM',  'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Wednesday': [
      {'period': 1, 'subject': 'Human Computer Interaction', 'teacher': 'Mam Wajeeha',             'room': 'D-1 (62)',    'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Compiler Construction',      'teacher': 'Mr. Nasir Mehdi',         'room': 'C-2.3 (40)', 'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Machine Learning',           'teacher': 'Mr. Bilal Shabir Qaisar', 'room': 'W-4 (52)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'HCI (LAB)',                  'teacher': 'Mam Wajeeha',             'room': 'A Block (70)','startTime': '1:40 PM',  'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Thursday': [
      {'period': 1, 'subject': 'Information Security',       'teacher': 'Mr. Ahmed Farid',         'room': 'C-4 (65)',    'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 4, 'subject': 'Compiler Construction (LAB)','teacher': 'Mr. Nasir Mehdi',         'room': 'A Block (58)','startTime': '1:40 PM',  'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Friday': [
      {'period': 1, 'subject': 'Information Security',       'teacher': 'Mr. Ahmed Farid',         'room': 'C-2.3 (60)', 'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Compiler Construction',      'teacher': 'Mr. Nasir Mehdi',         'room': 'D-9 (68)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Human Resource Management',  'teacher': 'Mr. Usman Tariq',         'room': 'A-3 (45)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
  },

  'SP23-BCS-7B': {
    'Monday': [
      {'period': 1, 'subject': 'Data Structures',            'teacher': 'Mr. Kashif Mehmood',      'room': 'B-3 (55)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Operating Systems',          'teacher': 'Mr. Zafar Iqbal',         'room': 'C-1 (60)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Web Engineering',            'teacher': 'Mr. Hamza Khalid',        'room': 'W-2 (50)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
    'Tuesday': [
      {'period': 2, 'subject': 'Artificial Intelligence',    'teacher': 'Mam Rabia Siddique',      'room': 'D-4 (66)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Data Structures (LAB)',      'teacher': 'Mr. Kashif Mehmood',      'room': 'A Block (45)','startTime': '1:40 PM', 'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Wednesday': [
      {'period': 1, 'subject': 'Software Engineering',       'teacher': 'Mam Sana Noor',           'room': 'B-8 (55)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Operating Systems',          'teacher': 'Mr. Zafar Iqbal',         'room': 'C-2 (60)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 5, 'subject': 'Discrete Mathematics',       'teacher': 'Mr. Junaid Bashir',       'room': 'D-9 (68)',   'startTime': '3:05 PM',  'endTime': '4:30 PM',  'duration': '1h 25m'},
    ],
    'Thursday': [
      {'period': 2, 'subject': 'Web Engineering (LAB)',      'teacher': 'Mr. Hamza Khalid',        'room': 'A Block (48)','startTime': '9:55 AM', 'endTime': '12:45 PM', 'duration': '2h 50m'},
      {'period': 4, 'subject': 'Artificial Intelligence',    'teacher': 'Mam Rabia Siddique',      'room': 'C-5 (65)',   'startTime': '1:40 PM',  'endTime': '3:05 PM',  'duration': '1h 25m'},
    ],
    'Friday': [
      {'period': 1, 'subject': 'Software Engineering',       'teacher': 'Mam Sana Noor',           'room': 'B-6 (55)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Discrete Mathematics',       'teacher': 'Mr. Junaid Bashir',       'room': 'D-7 (68)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Data Structures',            'teacher': 'Mr. Kashif Mehmood',      'room': 'A-5 (45)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
  },

  'SP24-BCS-4A': {
    'Monday': [
      {'period': 1, 'subject': 'Object Oriented Programming','teacher': 'Mr. Imran Haider',        'room': 'A-1 (40)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Digital Logic Design',       'teacher': 'Mr. Tariq Mahmood',       'room': 'B-2 (58)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Calculus & Analytical Geo',  'teacher': 'Mam Ayesha Rafiq',        'room': 'C-3 (62)',   'startTime': '1:40 PM',  'endTime': '3:05 PM',  'duration': '1h 25m'},
    ],
    'Tuesday': [
      {'period': 1, 'subject': 'Communication Skills',       'teacher': 'Mam Nadia Hussain',       'room': 'D-2 (55)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'OOP (LAB)',                  'teacher': 'Mr. Imran Haider',        'room': 'A Block (40)','startTime': '11:20 AM','endTime': '2:10 PM',  'duration': '2h 50m'},
    ],
    'Wednesday': [
      {'period': 2, 'subject': 'Digital Logic Design',       'teacher': 'Mr. Tariq Mahmood',       'room': 'B-4 (58)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Calculus & Analytical Geo',  'teacher': 'Mam Ayesha Rafiq',        'room': 'C-1 (62)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 5, 'subject': 'Pakistan Studies',           'teacher': 'Mr. Arshad Mehmood',      'room': 'D-5 (70)',   'startTime': '3:05 PM',  'endTime': '4:30 PM',  'duration': '1h 25m'},
    ],
    'Thursday': [
      {'period': 1, 'subject': 'Object Oriented Programming','teacher': 'Mr. Imran Haider',        'room': 'A-3 (40)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Communication Skills',       'teacher': 'Mam Nadia Hussain',       'room': 'W-1 (48)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'DLD (LAB)',                  'teacher': 'Mr. Tariq Mahmood',       'room': 'A Block (58)','startTime': '1:40 PM', 'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Friday': [
      {'period': 2, 'subject': 'Pakistan Studies',           'teacher': 'Mr. Arshad Mehmood',      'room': 'C-6 (70)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Calculus & Analytical Geo',  'teacher': 'Mam Ayesha Rafiq',        'room': 'B-9 (62)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
  },

  'FA25-FSN-3B': {
    'Monday': [
      {'period': 1, 'subject': 'Food Microbiology',          'teacher': 'Mam Amina Malik',         'room': 'C-7 (45)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Nutrition & Dietetics',      'teacher': 'Mam Farah Naz',           'room': 'D-3 (50)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
    'Tuesday': [
      {'period': 1, 'subject': 'Food Chemistry',             'teacher': 'Mr. Saeed Anwar',         'room': 'B-1 (55)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Biochemistry',               'teacher': 'Mam Saira Batool',        'room': 'A-4 (42)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Food Micro (LAB)',           'teacher': 'Mam Amina Malik',         'room': 'Lab-3 (30)', 'startTime': '1:40 PM',  'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Wednesday': [
      {'period': 2, 'subject': 'Nutrition & Dietetics',      'teacher': 'Mam Farah Naz',           'room': 'C-2 (50)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Food Chemistry',             'teacher': 'Mr. Saeed Anwar',         'room': 'D-6 (55)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 5, 'subject': 'Islamic Studies',            'teacher': 'Mr. Qari Tahir',          'room': 'B-5 (65)',   'startTime': '3:05 PM',  'endTime': '4:30 PM',  'duration': '1h 25m'},
    ],
    'Thursday': [
      {'period': 1, 'subject': 'Biochemistry',               'teacher': 'Mam Saira Batool',        'room': 'A-2 (42)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Food Chemistry (LAB)',       'teacher': 'Mr. Saeed Anwar',         'room': 'Lab-1 (30)', 'startTime': '11:20 AM', 'endTime': '2:10 PM',  'duration': '2h 50m'},
    ],
    'Friday': [
      {'period': 1, 'subject': 'Food Microbiology',          'teacher': 'Mam Amina Malik',         'room': 'C-8 (45)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Islamic Studies',            'teacher': 'Mr. Qari Tahir',          'room': 'D-1 (65)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 3, 'subject': 'Nutrition & Dietetics',      'teacher': 'Mam Farah Naz',           'room': 'B-7 (50)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
    ],
  },

  'SP23-BCS-7A': {
    'Monday': [
      {'period': 2, 'subject': 'Machine Learning',           'teacher': 'Mr. Bilal Shabir Qaisar', 'room': 'D-7 (72)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Information Security',       'teacher': 'Mr. Ahmed Farid',         'room': 'W-4 (52)',   'startTime': '1:40 PM',  'endTime': '3:05 PM',  'duration': '1h 25m'},
    ],
    'Tuesday': [
      {'period': 1, 'subject': 'Compiler Construction',      'teacher': 'Mr. Nasir Mehdi',         'room': 'B-5 (62)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 3, 'subject': 'Human Resource Management',  'teacher': 'Mr. Usman Tariq',         'room': 'A-6 (44)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 5, 'subject': 'HCI',                        'teacher': 'Mam Wajeeha',             'room': 'C-2.3 (70)', 'startTime': '3:05 PM',  'endTime': '4:30 PM',  'duration': '1h 25m'},
    ],
    'Wednesday': [
      {'period': 1, 'subject': 'Information Security',       'teacher': 'Mr. Ahmed Farid',         'room': 'C-4 (65)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'Machine Learning',           'teacher': 'Mr. Bilal Shabir Qaisar', 'room': 'D-2 (72)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Compiler Construction (LAB)','teacher': 'Mr. Nasir Mehdi',         'room': 'A Block (62)','startTime': '1:40 PM', 'endTime': '4:30 PM',  'duration': '2h 50m'},
    ],
    'Thursday': [
      {'period': 3, 'subject': 'HCI',                        'teacher': 'Mam Wajeeha',             'room': 'B-3 (70)',   'startTime': '11:20 AM', 'endTime': '12:20 PM', 'duration': '1 hour'},
      {'period': 5, 'subject': 'Human Resource Management',  'teacher': 'Mr. Usman Tariq',         'room': 'D-8 (61)',   'startTime': '3:05 PM',  'endTime': '4:30 PM',  'duration': '1h 25m'},
    ],
    'Friday': [
      {'period': 1, 'subject': 'Compiler Construction',      'teacher': 'Mr. Nasir Mehdi',         'room': 'B-5 (62)',   'startTime': '8:30 AM',  'endTime': '9:55 AM',  'duration': '1h 25m'},
      {'period': 2, 'subject': 'HCI',                        'teacher': 'Mam Wajeeha',             'room': 'C-3 (70)',   'startTime': '9:55 AM',  'endTime': '10:55 AM', 'duration': '1 hour'},
      {'period': 4, 'subject': 'Machine Learning',           'teacher': 'Mr. Bilal Shabir Qaisar', 'room': 'W-6 (48)',   'startTime': '1:40 PM',  'endTime': '3:05 PM',  'duration': '1h 25m'},
    ],
  },
};

// ─── Period accent colors (cycles through palette) ────────────────────────────

Color _periodAccentColor(int period) {
  const colors = [kOrange, kTeal, kPurple, kBlueAccent, kPink, kGreen];
  return colors[(period - 1) % colors.length];
}

// ─── Main Screen ──────────────────────────────────────────────────────────────

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDayIndex = 2;

  final TextEditingController _searchController = TextEditingController();
  String _selectedSection = 'SP23-BCS-7C';
  List<String> _suggestions = [];
  bool _showSuggestions = false;

  final List<String> _allSections = sectionTimetables.keys.toList();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    final trimmed = query.trim().toUpperCase();
    if (trimmed.isEmpty) {
      setState(() {
        _suggestions = [];
        _showSuggestions = false;
      });
      return;
    }
    setState(() {
      _suggestions = _allSections
          .where((s) => s.toUpperCase().contains(trimmed))
          .toList();
      _showSuggestions = _suggestions.isNotEmpty;
    });
  }

  void _selectSection(String section) {
    setState(() {
      _selectedSection = section;
      _searchController.text = section;
      _showSuggestions = false;
      _suggestions = [];
    });
    FocusScope.of(context).unfocus();
  }

  void _dismissSuggestions() {
    setState(() {
      _showSuggestions = false;
      _suggestions = [];
    });
    FocusScope.of(context).unfocus();
  }

  List<ClassSchedule> get _currentSchedule {
    final dayName = dayKeyToFull[days[_selectedDayIndex]]!;
    final dayData = sectionTimetables[_selectedSection]?[dayName] ?? [];
    return dayData.map(ClassSchedule.fromMap).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismissSuggestions,
      child: Scaffold(
        backgroundColor: kBgLavender,
        body: Column(
          children: [
            // ── Blue Header ────────────────────────────────────────────────
            _ScheduleHeader(section: _selectedSection),

            // ── Content area ───────────────────────────────────────────────
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 18),

                  // ── Day Selector ─────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DaySelector(
                      days: days,
                      selectedIndex: _selectedDayIndex,
                      onDaySelected: (index) {
                        _dismissSuggestions();
                        setState(() => _selectedDayIndex = index);
                      },
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ── Search Bar ────────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        _ActiveSearchBar(
                          controller: _searchController,
                          onChanged: _onSearchChanged,
                          hintText: _selectedSection,
                        ),
                        if (_showSuggestions)
                          Positioned(
                            top: 54,
                            left: 0,
                            right: 0,
                            child: _SuggestionsDropdown(
                              suggestions: _suggestions,
                              onSelect: _selectSection,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Schedule List ─────────────────────────────────────────
                  Expanded(
                    child: _currentSchedule.isEmpty
                        ? _EmptyDayView(
                      dayName: dayKeyToFull[days[_selectedDayIndex]]!,
                      section: _selectedSection,
                    )
                        : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      itemCount: _currentSchedule.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ClassCard(
                            schedule: _currentSchedule[index]),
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

// ─── Schedule Header (matches reference blue header style) ────────────────────

class _ScheduleHeader extends StatelessWidget {
  final String section;

  const _ScheduleHeader({required this.section});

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
              // Top row: avatar + bell
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_rounded,
                        color: Colors.white, size: 24),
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
                'Class Schedule',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Timetable',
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
                child: Text(
                  section,
                  style: const TextStyle(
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

// ─── Active Search Bar ────────────────────────────────────────────────────────

class _ActiveSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String hintText;

  const _ActiveSearchBar({
    required this.controller,
    required this.onChanged,
    required this.hintText,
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
              decoration: InputDecoration(
                hintText: 'Search section... (e.g. $hintText)',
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

// ─── Suggestions Dropdown ─────────────────────────────────────────────────────

class _SuggestionsDropdown extends StatelessWidget {
  final List<String> suggestions;
  final ValueChanged<String> onSelect;

  const _SuggestionsDropdown({
    required this.suggestions,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(16),
      color: Colors.white,
      shadowColor: kPrimaryBlue.withOpacity(0.15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: suggestions.asMap().entries.map((entry) {
            final isLast = entry.key == suggestions.length - 1;
            return InkWell(
              onTap: () => onSelect(entry.value),
              borderRadius: BorderRadius.vertical(
                top: entry.key == 0
                    ? const Radius.circular(14)
                    : Radius.zero,
                bottom: isLast ? const Radius.circular(14) : Radius.zero,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 13),
                decoration: BoxDecoration(
                  border: isLast
                      ? null
                      : Border(
                      bottom: BorderSide(
                          color: Colors.grey.shade100, width: 1)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: kPrimaryBlue.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.school_rounded,
                          size: 16, color: kPrimaryBlue),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      entry.value,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kTextDark,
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

// ─── Empty Day View ───────────────────────────────────────────────────────────

class _EmptyDayView extends StatelessWidget {
  final String dayName;
  final String section;

  const _EmptyDayView({required this.dayName, required this.section});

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
              color: kPrimaryBlue.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.event_available_rounded,
                size: 40, color: kPrimaryBlue.withOpacity(0.5)),
          ),
          const SizedBox(height: 16),
          Text(
            'No classes on $dayName',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kTextMedium,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            section,
            style: const TextStyle(
              fontSize: 13,
              color: kTextLight,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Day Selector Widget ──────────────────────────────────────────────────────

class DaySelector extends StatelessWidget {
  final List<String> days;
  final int selectedIndex;
  final ValueChanged<int> onDaySelected;

  const DaySelector({
    super.key,
    required this.days,
    required this.selectedIndex,
    required this.onDaySelected,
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
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(5),
      child: Row(
        children: List.generate(days.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onDaySelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: isSelected ? kPrimaryBlue : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  days[index][0].toUpperCase() +
                      days[index].substring(1), // Capitalize
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : kTextLight,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── Class Card Widget ────────────────────────────────────────────────────────

class ClassCard extends StatelessWidget {
  final ClassSchedule schedule;

  const ClassCard({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    final accentColor = _periodAccentColor(schedule.period);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _LeftPanel(schedule: schedule, accentColor: accentColor),
            Expanded(child: _CardContent(schedule: schedule, accentColor: accentColor)),
          ],
        ),
      ),
    );
  }
}

// ─── Left Panel ───────────────────────────────────────────────────────────────

class _LeftPanel extends StatelessWidget {
  final ClassSchedule schedule;
  final Color accentColor;

  const _LeftPanel({required this.schedule, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Period number in colored circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: accentColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '${schedule.period}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: [
              Text(
                schedule.startTime,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: accentColor,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                '|',
                style: TextStyle(
                  fontSize: 10,
                  color: accentColor.withOpacity(0.4),
                ),
              ),
              Text(
                schedule.endTime,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: accentColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              schedule.duration,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Card Content ─────────────────────────────────────────────────────────────

class _CardContent extends StatelessWidget {
  final ClassSchedule schedule;
  final Color accentColor;

  const _CardContent({required this.schedule, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, right: 14, bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            schedule.subject,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: kTextDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          // Teacher row
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.person_rounded,
                    size: 16, color: kOrange),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      schedule.teacher,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: kTextDark,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Text(
                      'Teacher',
                      style: TextStyle(
                        fontSize: 10,
                        color: kTextLight,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Room row
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.location_on_rounded,
                    size: 16, color: accentColor),
              ),
              const SizedBox(width: 8),
              Text(
                schedule.room,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kTextDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}