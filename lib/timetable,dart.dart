

import 'package:flutter/material.dart';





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
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

const List<ClassSchedule> scheduleData = [
  ClassSchedule(
    period: 1,
    subject: 'Machine Learning',
    teacher: 'Mr. Bilal Shabir Qaisar',
    room: 'D7 (72)',
    startTime: '8:30 AM',
    endTime: '9:55 AM',
    duration: '1h 25m',
  ),
  ClassSchedule(
    period: 2,
    subject: 'Machine Learning',
    teacher: 'Mr. Bilal Shabir Qaisar',
    room: 'D7 (72)',
    startTime: '9:55 AM',
    endTime: '11:20 AM',
    duration: '1h 25m',
  ),
  ClassSchedule(
    period: 3,
    subject: 'Machine Learning',
    teacher: 'Mr. Bilal Shabir Qaisar',
    room: 'D7 (72)',
    startTime: '11:20 AM',
    endTime: '12:40 PM',
    duration: '1h 25m',

  ),
  ClassSchedule(
    period: 4,
    subject: 'Machine Learning',
    teacher: 'Mr. Bilal Shabir Qaisar',
    room: 'D7 (72)',
    startTime: '01:40 PM',
    endTime: '03:05 PM',
    duration: '1h 25m',
  ),
  ClassSchedule(
    period: 5,
    subject: 'Machine Learning',
    teacher: 'Mr. Bilal Shabir Qaisar',
    room: 'D7 (72)',
    startTime: '03:05 PM',
    endTime: '04:30 PM',
    duration: '1h 25m',
  ),
];

const List<String> days = ['mon', 'tue', 'wed', 'thu', 'fri'];

// ─── Color Constants ──────────────────────────────────────────────────────────

const Color kPrimaryTeal = Color(0xFF009D95);
const Color kDarkTeal = Color(0xFF145866);
const Color kBorderTeal = Color(0xFF1B5C6A);
const Color kDeepTeal = Color(0xFF005163);

// ─── Main Screen ──────────────────────────────────────────────────────────────

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDayIndex = 2; // Wednesday selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Day Selector
            DaySelector(
              days: days,
              selectedIndex: _selectedDayIndex,
              onDaySelected: (index) {
                setState(() => _selectedDayIndex = index);
              },
            ),
            const SizedBox(height: 14),
            // Search Bar
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: SearchBarWidget(placeholder: 'SP23-BCS-7-C (61)'),
            ),
            const SizedBox(height: 14),
            // Schedule List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 4),
                itemCount: scheduleData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ClassCard(schedule: scheduleData[index]),
                  );
                },
              ),
            ),
          ],
        ),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: kBorderTeal, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(days.length, (index) {
            final isSelected = index == selectedIndex;
            return GestureDetector(
              onTap: () => onDaySelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 55,
                height: 25,
                decoration: BoxDecoration(
                  color: isSelected ? kDeepTeal : Colors.white,
                  border: isSelected
                      ? null
                      : Border.all(color: Colors.black, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  days[index],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─── Search Bar Widget ────────────────────────────────────────────────────────

class SearchBarWidget extends StatelessWidget {
  final String placeholder;

  const SearchBarWidget({super.key, required this.placeholder});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              placeholder,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(0, 0, 0, 0.4),
              ),
            ),
          ),
          const Icon(Icons.search, size: 26, color: Colors.black),
        ],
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: kBorderTeal, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left teal panel
            _LeftPanel(schedule: schedule),
            // Right content
            Expanded(
              child: _CardContent(schedule: schedule),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Left Panel ───────────────────────────────────────────────────────────────

class _LeftPanel extends StatelessWidget {
  final ClassSchedule schedule;

  const _LeftPanel({required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 83,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kPrimaryTeal,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Period number
          Text(
            '${schedule.period}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1.2,
            ),
          ),
          // Time range
          Column(
            children: [
              Text(
                schedule.startTime,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const Text(
                '-',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              Text(
                schedule.endTime,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          // Divider
          Opacity(
            opacity: 0.5,
            child: Container(
              height: 1,
              color: Colors.white,
            ),
          ),
          // Duration
          Text(
            schedule.duration,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white,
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

  const _CardContent({required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, right: 10, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subject title
          Text(
            schedule.subject,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          // Teacher info pill
          _InfoPill(
            icon: Icons.person,
            primaryText: schedule.teacher,
            secondaryText: 'Teacher',
          ),
          const SizedBox(height: 8),
          // Location pill
          _InfoPill(
            icon: Icons.location_on,
            primaryText: schedule.room,
            secondaryText: null,
            iconColor: Colors.orange,
          ),
        ],
      ),
    );
  }
}

// ─── Info Pill Widget ─────────────────────────────────────────────────────────

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String primaryText;
  final String? secondaryText;
  final Color iconColor;

  const _InfoPill({
    required this.icon,
    required this.primaryText,
    this.secondaryText,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: kDarkTeal,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 6),
          Flexible(
            child: secondaryText != null
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  primaryText,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  secondaryText!,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            )
                : Text(
              primaryText,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}