import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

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

  // Status
  static const Color passGreen  = Color(0xFF1DAF6E);
  static const Color passBg     = Color(0xFFE8F8F0);
  static const Color failRed    = Color(0xFFE03B3B);
  static const Color failBg     = Color(0xFFFDECEC);
}

// ─── Data Models ──────────────────────────────────────────────────────────────

enum AttendanceType   { all, classType, lab }
enum AttendanceStatus { all, present, absent }

class AttendanceRecord {
  final String type;
  final bool isPresent;
  final String date;
  final String startTime;
  final String endTime;

  const AttendanceRecord({
    required this.type,
    required this.isPresent,
    required this.date,
    required this.startTime,
    required this.endTime,
  });
}

// ─── Sample Data ──────────────────────────────────────────────────────────────

const List<AttendanceRecord> allRecords = [
  AttendanceRecord(type: 'Class', isPresent: false, date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
  AttendanceRecord(type: 'Lab',   isPresent: true,  date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
  AttendanceRecord(type: 'Lab',   isPresent: false, date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
  AttendanceRecord(type: 'Class', isPresent: true,  date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
  AttendanceRecord(type: 'Class', isPresent: false, date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
  AttendanceRecord(type: 'Class', isPresent: false, date: '4/3/2026', startTime: '10:00:00 AM', endTime: '10:00:00 AM'),
];

// ─── Attendance Screen ────────────────────────────────────────────────────────

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  AttendanceType   _typeFilter   = AttendanceType.all;
  AttendanceStatus _statusFilter = AttendanceStatus.all;

  static const int classTotalSessions   = 9;
  static const int classPresentSessions = 9;
  static const int labTotalSessions     = 9;
  static const int labPresentSessions   = 0;

  List<AttendanceRecord> get filteredRecords {
    return allRecords.where((r) {
      final typeMatch =
          _typeFilter == AttendanceType.all ||
              (_typeFilter == AttendanceType.classType && r.type == 'Class') ||
              (_typeFilter == AttendanceType.lab        && r.type == 'Lab');
      final statusMatch =
          _statusFilter == AttendanceStatus.all ||
              (_statusFilter == AttendanceStatus.present && r.isPresent) ||
              (_statusFilter == AttendanceStatus.absent  && !r.isPresent);
      return typeMatch && statusMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Header gradient band ──────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 230,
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
              children: [

                // ── Header area (gradient zone) ──────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                  child: Column(
                    children: [
                      // Back + title bar
                      _TitleBar(),
                      const SizedBox(height: 18),

                      // CLASS + LAB cards
                      Row(
                        children: [
                          Expanded(
                            child: _AttendanceCard(
                              label: 'CLASS',
                              percentage: classTotalSessions > 0
                                  ? (classPresentSessions / classTotalSessions * 100).round()
                                  : 0,
                              total:   classTotalSessions,
                              present: classPresentSessions,
                              absent:  classTotalSessions - classPresentSessions,
                              accent:  AppColors.passGreen,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _AttendanceCard(
                              label: 'LAB',
                              percentage: labTotalSessions > 0
                                  ? (labPresentSessions / labTotalSessions * 100).round()
                                  : 0,
                              total:   labTotalSessions,
                              present: labPresentSessions,
                              absent:  labTotalSessions - labPresentSessions,
                              accent:  AppColors.failRed,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ── Filter row (below gradient, on light bg) ──────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _FilterColumn<AttendanceType>(
                          label: 'Attendance Type',
                          options: const [
                            (AttendanceType.all,       'All'),
                            (AttendanceType.classType, 'Class'),
                            (AttendanceType.lab,       'Lab'),
                          ],
                          selected: _typeFilter,
                          onSelected: (v) => setState(() => _typeFilter = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _FilterColumn<AttendanceStatus>(
                          label: 'Status',
                          options: const [
                            (AttendanceStatus.all,     'All'),
                            (AttendanceStatus.present, 'Present'),
                            (AttendanceStatus.absent,  'Absent'),
                          ],
                          selected: _statusFilter,
                          onSelected: (v) => setState(() => _statusFilter = v),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── Table ─────────────────────────────────────────
                const _TableHeader(),

                Expanded(
                  child: filteredRecords.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off_rounded,
                            size: 48,
                            color: AppColors.textSecondary.withOpacity(0.4)),
                        const SizedBox(height: 10),
                        const Text(
                          'No records found',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: filteredRecords.length,
                    itemBuilder: (_, i) => _AttendanceRow(
                      record: filteredRecords[i],
                      isLast: i == filteredRecords.length - 1,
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

// ─── Title Bar ────────────────────────────────────────────────────────────────

class _TitleBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Back button
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
              border: Border.all(
                  color: Colors.white.withOpacity(0.35), width: 1.2),
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Attendance',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.4,
              ),
            ),
            SizedBox(height: 1),
            Text(
              'Track your class & lab attendance',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Attendance Card ──────────────────────────────────────────────────────────

class _AttendanceCard extends StatelessWidget {
  final String label;
  final int percentage;
  final int total;
  final int present;
  final int absent;
  final Color accent;

  const _AttendanceCard({
    required this.label,
    required this.percentage,
    required this.total,
    required this.present,
    required this.absent,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 172,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Label strip
          Container(
            height: 38,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.08),
              borderRadius: const BorderRadius.only(
                topLeft:  Radius.circular(19),
                topRight: Radius.circular(19),
              ),
              border: Border(
                bottom: BorderSide(
                    color: accent.withOpacity(0.14), width: 1),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: accent,
                letterSpacing: 0.8,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Circular gauge
          _CircularGauge(percentage: percentage, accent: accent),

          const Spacer(),

          // Stats row
          Container(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _MiniStat(label: 'Total', value: '$total',   color: AppColors.textSecondary),
                _VertDivider(),
                _MiniStat(label: 'P',     value: '$present', color: AppColors.passGreen),
                _VertDivider(),
                _MiniStat(label: 'A',     value: '$absent',  color: AppColors.failRed),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: color,
            letterSpacing: -0.3,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1, height: 28,
      color: AppColors.border,
    );
  }
}

// ─── Circular Gauge ───────────────────────────────────────────────────────────

class _CircularGauge extends StatelessWidget {
  final int percentage;
  final Color accent;

  const _CircularGauge({required this.percentage, required this.accent});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76, height: 66,
      child: CustomPaint(
        painter: _RingPainter(
          progress: percentage / 100.0,
          accent: accent,
        ),
        child: Center(
          child: Text(
            '$percentage%',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: accent,
              letterSpacing: -0.3,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color accent;

  _RingPainter({required this.progress, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 5;

    // Track
    final trackPaint = Paint()
      ..color = const Color(0xFFECEFF9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.accent != accent;
}

// ─── Filter Column ────────────────────────────────────────────────────────────

class _FilterColumn<T> extends StatelessWidget {
  final String label;
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  const _FilterColumn({
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: options.map((opt) {
              final isSelected = opt.$1 == selected;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onSelected(opt.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      opt.$2,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─── Table Header ─────────────────────────────────────────────────────────────

class _TableHeader extends StatelessWidget {
  const _TableHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      margin: const EdgeInsets.symmetric(horizontal: 22),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        children: const [
          _HeaderCell(label: 'Type',       flex: 2),
          _HeaderCell(label: 'Status',     flex: 3),
          _HeaderCell(label: 'Start Time', flex: 4),
          _HeaderCell(label: 'End Time',   flex: 4),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final int flex;

  const _HeaderCell({required this.label, required this.flex});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

// ─── Attendance Row ───────────────────────────────────────────────────────────

class _AttendanceRow extends StatelessWidget {
  final AttendanceRecord record;
  final bool isLast;

  const _AttendanceRow({required this.record, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    final isPresent   = record.isPresent;
    final statusColor = isPresent ? AppColors.passGreen : AppColors.failRed;
    final statusBg    = isPresent ? AppColors.passBg    : AppColors.failBg;
    final typeColor   = record.type == 'Class'
        ? AppColors.primary
        : const Color(0xFF9B7FFF);
    final typeBg      = record.type == 'Class'
        ? AppColors.primary.withOpacity(0.07)
        : const Color(0xFF9B7FFF).withOpacity(0.07);

    return Container(
      height: 62,
      margin: const EdgeInsets.fromLTRB(22, 6, 22, 0),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Type badge
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: typeBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  record.type,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: typeColor,
                  ),
                ),
              ),
            ),
          ),

          // Status pill
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: statusColor.withOpacity(0.25), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPresent
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      size: 11,
                      color: statusColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isPresent ? 'Present' : 'Absent',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Start time
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  record.date,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  record.startTime,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // End time
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  record.date,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  record.endTime,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: AppColors.textSecondary,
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