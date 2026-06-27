import 'package:flutter/material.dart';

void main() {
  runApp(const FreeRoomsApp());
}

// ─────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────

class Room {
  final String id;
  final int capacity;

  const Room({required this.id, required this.capacity});
}

class RoomBlock {
  final String blockLetter;
  final String blockName;
  final Color accentColor;
  final Color gradientStart;
  final Color gradientEnd;
  final List<Room> rooms;

  const RoomBlock({
    required this.blockLetter,
    required this.blockName,
    required this.accentColor,
    required this.gradientStart,
    required this.gradientEnd,
    required this.rooms,
  });

  int get totalRooms => rooms.length;
}

// ─────────────────────────────────────────
// SAMPLE DATA
// ─────────────────────────────────────────

final List<RoomBlock> sampleBlocks = [
  RoomBlock(
    blockLetter: 'A',
    blockName: 'G- Floor',
    accentColor: const Color(0xFFF97316),
    gradientStart: const Color(0xFFfef3ec),
    gradientEnd: const Color(0xFFfde6d0),
    rooms: const [
      Room(id: 'A-1', capacity: 60),
      Room(id: 'A-2', capacity: 45),
      Room(id: 'A-3', capacity: 55),
      Room(id: 'A-4', capacity: 40),
      Room(id: 'A-5', capacity: 50),
      Room(id: 'A-6', capacity: 38),
      Room(id: 'A-7', capacity: 48),
    ],
  ),
  RoomBlock(
    blockLetter: 'A',
    blockName: '1st- Floor',
    accentColor: const Color(0xFF3B4FD8),
    gradientStart: const Color(0xFFEEF0FC),
    gradientEnd: const Color(0xFFD9DDFA),
    rooms: const [
      Room(id: 'A-1.1', capacity: 70),
      Room(id: 'A-1.2', capacity: 65),
      Room(id: 'A-1.3', capacity: 60),
      Room(id: 'A-1.4', capacity: 55),
      Room(id: 'A-1.5', capacity: 50),
      Room(id: 'A-1.6', capacity: 45),
      Room(id: 'A-1.7', capacity: 40),
    ],
  ),
  RoomBlock(
    blockLetter: 'A',
    blockName: '2nd- Floor',
    accentColor: const Color(0xFF0D9488),
    gradientStart: const Color(0xFFECFDF5),
    gradientEnd: const Color(0xFFCCFBF1),
    rooms: const [
      Room(id: 'A-2.1', capacity: 80),
      Room(id: 'A-2.3', capacity: 60),
      Room(id: 'A-2.4', capacity: 55),
      Room(id: 'A-2.5', capacity: 50),
      Room(id: 'A-2.6', capacity: 45),
      Room(id: 'A-2.6', capacity: 42),
    ],
  ),
];

// ─────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────

class FreeRoomsApp extends StatelessWidget {
  const FreeRoomsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Class Rooms',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B4FD8)),
        scaffoldBackgroundColor: const Color(0xFFEEF0F7),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: const FreeRoomsScreen(),
    );
  }
}

// ─────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────

class FreeRoomsScreen extends StatelessWidget {
  const FreeRoomsScreen({super.key});

  int get totalFreeRooms =>
      sampleBlocks.fold(0, (sum, b) => sum + b.totalRooms);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF0F7),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopHeader(totalFree: totalFreeRooms),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: sampleBlocks.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: BlockCard(block: sampleBlocks[index]),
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

// ─────────────────────────────────────────
// TOP HEADER
// ─────────────────────────────────────────

class _TopHeader extends StatelessWidget {
  final int totalFree;
  const _TopHeader({required this.totalFree});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFF3B4FD8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Class ROOMS',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const Spacer(),
          Text(
            '$totalFree Class Rooms',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF3B4FD8),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// BLOCK CARD
// ─────────────────────────────────────────

class BlockCard extends StatefulWidget {
  final RoomBlock block;
  const BlockCard({super.key, required this.block});

  @override
  State<BlockCard> createState() => _BlockCardState();
}

class _BlockCardState extends State<BlockCard> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final b = widget.block;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: b.accentColor.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          // ── Floor header
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [b.gradientStart, b.gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  // Floor letter avatar
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: b.accentColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        b.blockLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.blockName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: b.accentColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${b.totalRooms} rooms',
                          style: TextStyle(
                            fontSize: 13,
                            color: b.accentColor.withOpacity(0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Collapse/expand icon
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: b.accentColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _expanded ? Icons.expand_less : Icons.expand_more,
                      color: b.accentColor,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Expandable body
          if (_expanded)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (b.rooms.isNotEmpty) ...[
                    _SectionHeader(
                      icon: Icons.meeting_room_outlined,
                      label: 'CLASSROOMS',
                      color: b.accentColor,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: b.rooms
                          .map((r) => _RoomTile(
                        room: r,
                        accentColor: b.accentColor,
                      ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// SECTION HEADER
// ─────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
            color: Color(0xFF555567),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// ROOM TILE
// ─────────────────────────────────────────

class _RoomTile extends StatelessWidget {
  final Room room;
  final Color accentColor;

  const _RoomTile({required this.room, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withOpacity(0.2), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            room.id,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: accentColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_outline,
                  size: 12, color: accentColor.withOpacity(0.7)),
              const SizedBox(width: 2),
              Text(
                '${room.capacity}',
                style: TextStyle(
                  fontSize: 11,
                  color: accentColor.withOpacity(0.75),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}