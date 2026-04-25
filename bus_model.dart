import 'dart:math';

class BusEntry {
  final String id;
  final String routeId;
  int occupancy; // 0–100

  BusEntry({
    required this.id,
    required this.routeId,
    required this.occupancy,
  });

  /// Simulate real-time fluctuation exactly like the JS version.
  void randomFluctuate() {
    final delta = Random().nextInt(21) - 10; // –10 … +10
    occupancy = (occupancy + delta).clamp(0, 100);
  }

  OccupancyLevel get level {
    if (occupancy > 70) return OccupancyLevel.high;
    if (occupancy > 40) return OccupancyLevel.medium;
    return OccupancyLevel.low;
  }

  String get statusText {
    switch (level) {
      case OccupancyLevel.high:
        return 'High Occupancy – Consider Next Bus';
      case OccupancyLevel.medium:
        return 'Medium Occupancy';
      case OccupancyLevel.low:
        return 'Low Occupancy';
    }
  }
}

enum OccupancyLevel { low, medium, high }

// Identical initial data to the JS busData array
final List<BusEntry> initialBusData = [
  BusEntry(id: 'B-001', routeId: 'ER01', occupancy: 45),
  BusEntry(id: 'B-002', routeId: 'SR02', occupancy: 78),
  BusEntry(id: 'B-003', routeId: 'DR03A', occupancy: 32),
  BusEntry(id: 'B-004', routeId: 'DR03B', occupancy: 91),
  BusEntry(id: 'B-005', routeId: 'DR05', occupancy: 56),
  BusEntry(id: 'B-006', routeId: 'DR06', occupancy: 23),
  BusEntry(id: 'B-007', routeId: 'DR07', occupancy: 67),
  BusEntry(id: 'B-008', routeId: 'SR08', occupancy: 88),
  BusEntry(id: 'B-009', routeId: 'ER09', occupancy: 34),
  BusEntry(id: 'B-010', routeId: 'ER10', occupancy: 72),
];
