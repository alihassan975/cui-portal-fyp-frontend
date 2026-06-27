import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
  static const Color accentOrange  = Color(0xFFFF8C42);
}

// ─── Block accent colors (updated — no green/purple) ─────────────────────────
const Map<String, Color> _blockAccents = {
  'A': Color(0xFFFF8C42),   // warm orange
  'B': Color(0xFF2E4BDB),   // indigo
  'C': Color(0xFF0AADA3),   // teal
  'D': Color(0xFFE0515F),   // rose-red
  'W': Color(0xFF3D7EDD),   // sky blue
};

Color _accentFor(String blockLetter) =>
    _blockAccents[blockLetter.toUpperCase()] ?? AppColors.primary;

// ─── Day / Slot constants ─────────────────────────────────────────────────────

const List<String> _days  = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
const List<String> _slots = ['1', '2', '3', '4', '5'];

// ─── Data Models ──────────────────────────────────────────────────────────────

class RoomInfo {
  final String id;          // e.g. 'A-1.1'
  final int    capacity;    // student capacity
  final bool   isLab;

  const RoomInfo({
    required this.id,
    required this.capacity,
    this.isLab = false,
  });
}

class BlockData {
  final String         letter;
  final List<RoomInfo> rooms;
  final List<RoomInfo> labs;

  const BlockData({
    required this.letter,
    required this.rooms,
    required this.labs,
  });

  String get name => '$letter- Block';
}

// ─── Dynamic Schedule Data ────────────────────────────────────────────────────
// Key: 'dayIndex-slotIndex'  (both 0-based)
// Value: List<BlockData> shown for that day+slot combination

final Map<String, List<BlockData>> _schedule = {

  // ── Monday ────────────────────────────────────────────────────────────────
  '0-0': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-1.1', capacity: 60), RoomInfo(id: 'A-2.1', capacity: 45),
      RoomInfo(id: 'A-3',   capacity: 55), RoomInfo(id: 'A-4',   capacity: 40),
      RoomInfo(id: 'A-1.2', capacity: 50), RoomInfo(id: 'A-2.2', capacity: 38),
    ], labs: [RoomInfo(id: 'A Lab-1', capacity: 30, isLab: true)]),
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-1',   capacity: 70), RoomInfo(id: 'B-2',   capacity: 65),
      RoomInfo(id: 'B-3',   capacity: 60), RoomInfo(id: 'B-4',   capacity: 55),
    ], labs: [RoomInfo(id: 'B Lab-3', capacity: 35, isLab: true)]),
  ],
  '0-1': [
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-5',   capacity: 48), RoomInfo(id: 'B-6',   capacity: 52),
      RoomInfo(id: 'B-7',   capacity: 67), RoomInfo(id: 'B-8',   capacity: 45),
      RoomInfo(id: 'B-2.1', capacity: 40),
    ], labs: [
      RoomInfo(id: 'B Lab-5', capacity: 30, isLab: true),
      RoomInfo(id: 'B Lab-7', capacity: 28, isLab: true),
    ]),
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-1',   capacity: 55), RoomInfo(id: 'C-2',   capacity: 60),
      RoomInfo(id: 'C-3',   capacity: 45), RoomInfo(id: 'C-4',   capacity: 50),
    ], labs: []),
  ],
  '0-2': [
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-1.1', capacity: 42), RoomInfo(id: 'C-1.2', capacity: 38),
      RoomInfo(id: 'C-2.1', capacity: 55), RoomInfo(id: 'C-2.2', capacity: 60),
      RoomInfo(id: 'C-3.1', capacity: 47), RoomInfo(id: 'C-4.1', capacity: 52),
    ], labs: [RoomInfo(id: 'C Lab-2', capacity: 32, isLab: true)]),
  ],
  '0-3': [
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-1',   capacity: 65), RoomInfo(id: 'D-2',   capacity: 58),
      RoomInfo(id: 'D-3',   capacity: 50), RoomInfo(id: 'D-4',   capacity: 44),
    ], labs: [RoomInfo(id: 'D Lab-4', capacity: 30, isLab: true)]),
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-3.1', capacity: 36), RoomInfo(id: 'A-4.1', capacity: 42),
      RoomInfo(id: 'A-2.3', capacity: 48),
    ], labs: []),
  ],
  '0-4': [
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-1',   capacity: 80), RoomInfo(id: 'W-2',   capacity: 75),
      RoomInfo(id: 'W-3',   capacity: 70), RoomInfo(id: 'W-4',   capacity: 65),
      RoomInfo(id: 'W-1.1', capacity: 55),
    ], labs: [RoomInfo(id: 'W Lab-1', capacity: 40, isLab: true)]),
  ],

  // ── Tuesday ───────────────────────────────────────────────────────────────
  '1-0': [
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-1',   capacity: 55), RoomInfo(id: 'C-2',   capacity: 48),
      RoomInfo(id: 'C-3',   capacity: 62), RoomInfo(id: 'C-1.3', capacity: 36),
      RoomInfo(id: 'C-2.3', capacity: 44),
    ], labs: [RoomInfo(id: 'C Lab-3', capacity: 28, isLab: true)]),
  ],
  '1-1': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-1',   capacity: 60), RoomInfo(id: 'A-2',   capacity: 55),
      RoomInfo(id: 'A-1.3', capacity: 40), RoomInfo(id: 'A-2.4', capacity: 45),
    ], labs: [
      RoomInfo(id: 'A Lab-2', capacity: 32, isLab: true),
      RoomInfo(id: 'A Lab-4', capacity: 30, isLab: true),
    ]),
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-5',   capacity: 55), RoomInfo(id: 'D-6',   capacity: 60),
      RoomInfo(id: 'D-7',   capacity: 48),
    ], labs: []),
  ],
  '1-2': [
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-9',   capacity: 50), RoomInfo(id: 'B-10',  capacity: 55),
      RoomInfo(id: 'B-11',  capacity: 45), RoomInfo(id: 'B-12',  capacity: 60),
      RoomInfo(id: 'B-1.1', capacity: 38), RoomInfo(id: 'B-1.2', capacity: 42),
    ], labs: [RoomInfo(id: 'B Lab-6', capacity: 35, isLab: true)]),
  ],
  '1-3': [
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-2.1', capacity: 65), RoomInfo(id: 'W-2.2', capacity: 58),
      RoomInfo(id: 'W-3.1', capacity: 50), RoomInfo(id: 'W-4.1', capacity: 70),
    ], labs: [RoomInfo(id: 'W Lab-2', capacity: 38, isLab: true)]),
  ],
  '1-4': [
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-8',   capacity: 52), RoomInfo(id: 'D-9',   capacity: 48),
      RoomInfo(id: 'D-1.1', capacity: 40), RoomInfo(id: 'D-2.1', capacity: 44),
    ], labs: [
      RoomInfo(id: 'D Lab-5', capacity: 30, isLab: true),
      RoomInfo(id: 'D Lab-7', capacity: 28, isLab: true),
    ]),
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-4.1', capacity: 38), RoomInfo(id: 'C-4.2', capacity: 42),
    ], labs: []),
  ],

  // ── Wednesday ─────────────────────────────────────────────────────────────
  '2-0': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-1',   capacity: 60), RoomInfo(id: 'A-2',   capacity: 45),
      RoomInfo(id: 'A-3',   capacity: 55), RoomInfo(id: 'A-4',   capacity: 40),
      RoomInfo(id: 'A-1.1', capacity: 50), RoomInfo(id: 'A-1.2', capacity: 38),
      RoomInfo(id: 'A-1.1', capacity: 48),
    ], labs: [RoomInfo(id: 'A Lab-9', capacity: 30, isLab: true)]),
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-1',   capacity: 70), RoomInfo(id: 'B-2',   capacity: 65),
      RoomInfo(id: 'B-7',   capacity: 60), RoomInfo(id: 'B-8',   capacity: 55),
      RoomInfo(id: 'B-10',  capacity: 48), RoomInfo(id: 'B-12',  capacity: 52),
      RoomInfo(id: 'B-14',  capacity: 44),
    ], labs: [
      RoomInfo(id: 'B Lab-5', capacity: 35, isLab: true),
      RoomInfo(id: 'B Lab-7', capacity: 28, isLab: true),
    ]),
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-1',   capacity: 55), RoomInfo(id: 'C-2',   capacity: 60),
      RoomInfo(id: 'C-3',   capacity: 45), RoomInfo(id: 'C-4',   capacity: 50),
      RoomInfo(id: 'C-1.1', capacity: 42), RoomInfo(id: 'C-1.2', capacity: 38),
      RoomInfo(id: 'C-1.2', capacity: 40), RoomInfo(id: 'C-1.4', capacity: 36),
      RoomInfo(id: 'C-2.1', capacity: 55), RoomInfo(id: 'C-2.2', capacity: 60),
    ], labs: []),
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-1',   capacity: 65), RoomInfo(id: 'D-4',   capacity: 58),
      RoomInfo(id: 'D-5',   capacity: 50), RoomInfo(id: 'D-7',   capacity: 44),
      RoomInfo(id: 'D-8',   capacity: 52), RoomInfo(id: 'D-9',   capacity: 48),
    ], labs: [RoomInfo(id: 'D Lab-9', capacity: 30, isLab: true)]),
  ],
  '2-1': [
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-3',   capacity: 55), RoomInfo(id: 'B-4',   capacity: 60),
      RoomInfo(id: 'B-5',   capacity: 48), RoomInfo(id: 'B-6',   capacity: 52),
    ], labs: [RoomInfo(id: 'B Lab-4', capacity: 32, isLab: true)]),
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-1',   capacity: 80), RoomInfo(id: 'W-2',   capacity: 75),
      RoomInfo(id: 'W-3',   capacity: 70), RoomInfo(id: 'W-1.1', capacity: 55),
    ], labs: []),
  ],
  '2-2': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-2.1', capacity: 44), RoomInfo(id: 'A-2.2', capacity: 50),
      RoomInfo(id: 'A-3.1', capacity: 36), RoomInfo(id: 'A-4.1', capacity: 42),
    ], labs: [RoomInfo(id: 'A Lab-3', capacity: 28, isLab: true)]),
  ],
  '2-3': [
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-3.1', capacity: 47), RoomInfo(id: 'C-3.2', capacity: 52),
      RoomInfo(id: 'C-4.1', capacity: 38), RoomInfo(id: 'C-4.2', capacity: 44),
    ], labs: [RoomInfo(id: 'C Lab-1', capacity: 30, isLab: true)]),
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-2.1', capacity: 40), RoomInfo(id: 'D-3.1', capacity: 45),
    ], labs: []),
  ],
  '2-4': [
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-4',   capacity: 65), RoomInfo(id: 'W-4.1', capacity: 70),
      RoomInfo(id: 'W-3.1', capacity: 60), RoomInfo(id: 'W-2.1', capacity: 58),
    ], labs: [RoomInfo(id: 'W Lab-3', capacity: 35, isLab: true)]),
  ],

  // ── Thursday ──────────────────────────────────────────────────────────────
  '3-0': [
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-1',   capacity: 65), RoomInfo(id: 'D-2',   capacity: 58),
      RoomInfo(id: 'D-3',   capacity: 50), RoomInfo(id: 'D-4',   capacity: 44),
      RoomInfo(id: 'D-1.1', capacity: 40),
    ], labs: [RoomInfo(id: 'D Lab-2', capacity: 32, isLab: true)]),
  ],
  '3-1': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-1',   capacity: 60), RoomInfo(id: 'A-2',   capacity: 55),
      RoomInfo(id: 'A-3',   capacity: 48), RoomInfo(id: 'A-1.3', capacity: 42),
    ], labs: [RoomInfo(id: 'A Lab-5', capacity: 30, isLab: true)]),
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-1',   capacity: 55), RoomInfo(id: 'C-2',   capacity: 60),
      RoomInfo(id: 'C-1.1', capacity: 42), RoomInfo(id: 'C-2.1', capacity: 55),
    ], labs: []),
  ],
  '3-2': [
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-1',   capacity: 80), RoomInfo(id: 'W-2',   capacity: 75),
      RoomInfo(id: 'W-1.1', capacity: 55), RoomInfo(id: 'W-1.2', capacity: 60),
      RoomInfo(id: 'W-2.1', capacity: 65),
    ], labs: [
      RoomInfo(id: 'W Lab-4', capacity: 40, isLab: true),
      RoomInfo(id: 'W Lab-5', capacity: 35, isLab: true),
    ]),
  ],
  '3-3': [
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-11',  capacity: 45), RoomInfo(id: 'B-12',  capacity: 60),
      RoomInfo(id: 'B-13',  capacity: 55), RoomInfo(id: 'B-14',  capacity: 50),
    ], labs: [RoomInfo(id: 'B Lab-8', capacity: 30, isLab: true)]),
  ],
  '3-4': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-4',   capacity: 40), RoomInfo(id: 'A-4.1', capacity: 42),
      RoomInfo(id: 'A-3.2', capacity: 38), RoomInfo(id: 'A-2.5', capacity: 46),
    ], labs: []),
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-6',   capacity: 55), RoomInfo(id: 'D-7',   capacity: 48),
      RoomInfo(id: 'D-8',   capacity: 52),
    ], labs: [RoomInfo(id: 'D Lab-6', capacity: 28, isLab: true)]),
  ],

  // ── Friday ────────────────────────────────────────────────────────────────
  '4-0': [
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-3',   capacity: 45), RoomInfo(id: 'C-4',   capacity: 50),
      RoomInfo(id: 'C-3.1', capacity: 47), RoomInfo(id: 'C-4.1', capacity: 38),
    ], labs: [RoomInfo(id: 'C Lab-4', capacity: 32, isLab: true)]),
  ],
  '4-1': [
    BlockData(letter: 'W', rooms: [
      RoomInfo(id: 'W-3',   capacity: 70), RoomInfo(id: 'W-4',   capacity: 65),
      RoomInfo(id: 'W-3.1', capacity: 60), RoomInfo(id: 'W-3.2', capacity: 55),
      RoomInfo(id: 'W-4.2', capacity: 68),
    ], labs: [RoomInfo(id: 'W Lab-6', capacity: 38, isLab: true)]),
  ],
  '4-2': [
    BlockData(letter: 'A', rooms: [
      RoomInfo(id: 'A-1',   capacity: 60), RoomInfo(id: 'A-1.1', capacity: 50),
      RoomInfo(id: 'A-1.4', capacity: 44), RoomInfo(id: 'A-2',   capacity: 55),
    ], labs: [RoomInfo(id: 'A Lab-6', capacity: 30, isLab: true)]),
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-1',   capacity: 70), RoomInfo(id: 'B-2',   capacity: 65),
      RoomInfo(id: 'B-3',   capacity: 60), RoomInfo(id: 'B-1.3', capacity: 40),
    ], labs: []),
  ],
  '4-3': [
    BlockData(letter: 'D', rooms: [
      RoomInfo(id: 'D-9',   capacity: 48), RoomInfo(id: 'D-5',   capacity: 50),
      RoomInfo(id: 'D-4.1', capacity: 42), RoomInfo(id: 'D-3.2', capacity: 38),
    ], labs: [RoomInfo(id: 'D Lab-8', capacity: 28, isLab: true)]),
  ],
  '4-4': [
    BlockData(letter: 'B', rooms: [
      RoomInfo(id: 'B-13',  capacity: 55), RoomInfo(id: 'B-14',  capacity: 50),
      RoomInfo(id: 'B-4.1', capacity: 44), RoomInfo(id: 'B-5.1', capacity: 48),
    ], labs: [
      RoomInfo(id: 'B Lab-9',  capacity: 32, isLab: true),
      RoomInfo(id: 'B Lab-10', capacity: 30, isLab: true),
    ]),
    BlockData(letter: 'C', rooms: [
      RoomInfo(id: 'C-2.2', capacity: 60), RoomInfo(id: 'C-1.4', capacity: 36),
    ], labs: []),
  ],
};

List<BlockData> _dataFor(int day, int slot) =>
    _schedule['$day-$slot'] ?? [];

// ─── Screen ───────────────────────────────────────────────────────────────────

class FreeSlotsScreen extends StatefulWidget {
  const FreeSlotsScreen({super.key});

  @override
  State<FreeSlotsScreen> createState() => _FreeSlotsScreenState();
}

class _FreeSlotsScreenState extends State<FreeSlotsScreen> {
  int _selectedDay  = 2;
  int _selectedSlot = 0;

  @override
  Widget build(BuildContext context) {
    final blocks = _dataFor(_selectedDay, _selectedSlot);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Header gradient ───────────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            height: 210,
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
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Free Slots',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.4,
                            ),
                          ),
                          SizedBox(height: 1),
                          Text(
                            'Available rooms by day & slot',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Day + Slot selectors
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: _ScheduleSelector(
                    days: _days,
                    slots: _slots,
                    selectedDay:  _selectedDay,
                    selectedSlot: _selectedSlot,
                    onDaySelected:  (i) => setState(() => _selectedDay  = i),
                    onSlotSelected: (i) => setState(() => _selectedSlot = i),
                  ),
                ),

                const SizedBox(height: 22),

                // Section label + count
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
                        'FREE ROOMS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                          letterSpacing: 1.3,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${blocks.fold(0, (s, b) => s + b.rooms.length + b.labs.length)} rooms free',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Scrollable block cards
                Expanded(
                  child: blocks.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.event_busy_rounded,
                            size: 52,
                            color: AppColors.textSecondary
                                .withOpacity(0.35)),
                        const SizedBox(height: 12),
                        const Text(
                          'No free rooms for this slot',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                    itemCount: blocks.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 16),
                    itemBuilder: (_, i) =>
                        _BlockCard(block: blocks[i]),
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

// ─── Schedule Selector ────────────────────────────────────────────────────────

class _ScheduleSelector extends StatelessWidget {
  final List<String> days;
  final List<String> slots;
  final int selectedDay;
  final int selectedSlot;
  final ValueChanged<int> onDaySelected;
  final ValueChanged<int> onSlotSelected;

  const _ScheduleSelector({
    required this.days,
    required this.slots,
    required this.selectedDay,
    required this.selectedSlot,
    required this.onDaySelected,
    required this.onSlotSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _SelectorRow(
            label: 'Day',
            items: days,
            selected: selectedDay,
            onSelected: onDaySelected,
          ),
          const SizedBox(height: 10),
          _SelectorRow(
            label: 'Slot',
            items: slots,
            selected: selectedSlot,
            onSelected: onSlotSelected,
          ),
        ],
      ),
    );
  }
}

class _SelectorRow extends StatelessWidget {
  final String label;
  final List<String> items;
  final int selected;
  final ValueChanged<int> onSelected;

  const _SelectorRow({
    required this.label,
    required this.items,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 34,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.4,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Row(
            children: List.generate(items.length, (i) {
              final isSelected = i == selected;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onSelected(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: 32,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceAlt,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      items[i],
                      style: TextStyle(
                        fontSize: 11,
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
            }),
          ),
        ),
      ],
    );
  }
}

// ─── Block Card ───────────────────────────────────────────────────────────────

class _BlockCard extends StatelessWidget {
  final BlockData block;

  const _BlockCard({required this.block});

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(block.letter);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.07),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Block header
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.09),
              borderRadius: const BorderRadius.only(
                topLeft:  Radius.circular(21),
                topRight: Radius.circular(21),
              ),
              border: Border(
                bottom: BorderSide(
                    color: accent.withOpacity(0.15), width: 1),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withOpacity(0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    block.letter,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${block.letter}- Block',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: accent,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Text(
                      '${block.rooms.length} rooms'
                          '${block.labs.isNotEmpty ? ' · ${block.labs.length} lab${block.labs.length > 1 ? 's' : ''}' : ''}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withOpacity(0.10),
                  ),
                  child: Icon(Icons.door_front_door_rounded,
                      size: 15, color: accent),
                ),
              ],
            ),
          ),

          // Rooms grid + labs
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SubLabel(
                    label: 'CLASSROOMS',
                    icon: Icons.meeting_room_rounded),
                const SizedBox(height: 10),
                _RoomGrid(rooms: block.rooms, accent: accent),

                if (block.labs.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  _SubLabel(
                      label: 'LABS',
                      icon: Icons.science_rounded,
                      color: AppColors.accentOrange),
                  const SizedBox(height: 10),
                  _LabRow(labs: block.labs),
                ],

                const SizedBox(height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Sub-section Label ────────────────────────────────────────────────────────

class _SubLabel extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _SubLabel({
    required this.label,
    required this.icon,
    this.color = AppColors.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: color,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }
}

// ─── Room Grid ────────────────────────────────────────────────────────────────

class _RoomGrid extends StatelessWidget {
  final List<RoomInfo> rooms;
  final Color accent;

  const _RoomGrid({required this.rooms, required this.accent});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.05,   // taller to fit capacity line
      ),
      itemCount: rooms.length,
      itemBuilder: (_, i) => _RoomTile(room: rooms[i], accent: accent),
    );
  }
}

// ─── Room Tile (with capacity) ────────────────────────────────────────────────

class _RoomTile extends StatefulWidget {
  final RoomInfo room;
  final Color    accent;

  const _RoomTile({required this.room, required this.accent});

  @override
  State<_RoomTile> createState() => _RoomTileState();
}

class _RoomTileState extends State<_RoomTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp:   (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: widget.accent.withOpacity(0.08),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
                color: widget.accent.withOpacity(0.20), width: 1),
          ),
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Room ID
              Text(
                widget.room.id,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: widget.accent,
                  letterSpacing: -0.1,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              // Capacity row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_rounded,
                      size: 9,
                      color: widget.accent.withOpacity(0.7)),
                  const SizedBox(width: 2),
                  Text(
                    '${widget.room.capacity}',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: widget.accent.withOpacity(0.8),
                    ),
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

// ─── Lab Row ─────────────────────────────────────────────────────────────────

class _LabRow extends StatelessWidget {
  final List<RoomInfo> labs;

  const _LabRow({required this.labs});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: labs.map((lab) => _LabChip(lab: lab)).toList(),
    );
  }
}

class _LabChip extends StatelessWidget {
  final RoomInfo lab;

  const _LabChip({required this.lab});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accentOrange.withOpacity(0.09),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: AppColors.accentOrange.withOpacity(0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.science_rounded,
              size: 13, color: AppColors.accentOrange),
          const SizedBox(width: 6),
          Text(
            lab.id,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.accentOrange,
              letterSpacing: -0.1,
            ),
          ),
          const SizedBox(width: 6),
          // Capacity in lab chip
          Row(
            children: [
              Icon(Icons.person_rounded,
                  size: 10,
                  color: AppColors.accentOrange.withOpacity(0.7)),
              const SizedBox(width: 2),
              Text(
                '${lab.capacity}',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.accentOrange.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}