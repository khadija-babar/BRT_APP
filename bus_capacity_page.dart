import 'dart:async';
import 'package:flutter/material.dart';
import '../models/bus_model.dart';
import '../models/route_model.dart';
import '../utils/constants.dart';

class BusCapacityPage extends StatefulWidget {
  const BusCapacityPage({super.key});

  @override
  State<BusCapacityPage> createState() => _BusCapacityPageState();
}

class _BusCapacityPageState extends State<BusCapacityPage> {
  // Own mutable copy so we can mutate occupancy
  late final List<BusEntry> _buses;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _buses = initialBusData
        .map((b) => BusEntry(
            id: b.id, routeId: b.routeId, occupancy: b.occupancy))
        .toList();

    // Replicate setInterval(updateBusCapacity, 30000) from the JS
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      setState(() {
        for (final bus in _buses) {
          bus.randomFluctuate();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _buses.length,
      itemBuilder: (_, i) {
        final bus = _buses[i];
        final route =
            brtRoutes.firstWhere((r) => r.id == bus.routeId,
                orElse: () => brtRoutes.first);
        return _BusCapacityCard(bus: bus, route: route);
      },
    );
  }
}

class _BusCapacityCard extends StatelessWidget {
  final BusEntry bus;
  final BrtRoute route;

  const _BusCapacityCard({required this.bus, required this.route});

  Color get _progressColor {
    switch (bus.level) {
      case OccupancyLevel.high:
        return AppColors.occupancyHigh;
      case OccupancyLevel.medium:
        return AppColors.occupancyMedium;
      case OccupancyLevel.low:
        return AppColors.occupancyLow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(242),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(18),
              blurRadius: 16,
              offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bus header row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.directions_bus,
                          color: AppColors.primaryGreen, size: 20),
                      const SizedBox(width: 6),
                      Text(bus.id,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryGreen)),
                    ]),
                    const SizedBox(height: 4),
                    Text(route.name,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 3),
                    Row(children: [
                      const Icon(Icons.access_time,
                          size: 12, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('${route.headway} frequency',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    ]),
                  ],
                ),
              ),
              const Icon(Icons.people_outline,
                  color: AppColors.primaryGreen, size: 28),
            ],
          ),
          const SizedBox(height: 14),

          // Occupancy bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Occupancy Level',
                  style: TextStyle(fontSize: 13, color: Colors.grey)),
              Text('${bus.occupancy}%',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: bus.occupancy / 100,
              backgroundColor: const Color(0xFFE0E0E0),
              color: _progressColor,
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 10),

          // Status text
          Row(children: [
            Icon(Icons.info_outline, color: _progressColor, size: 15),
            const SizedBox(width: 6),
            Flexible(
              child: Text(bus.statusText,
                  style: TextStyle(
                      color: _progressColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12)),
            ),
          ]),
          const SizedBox(height: 5),

          // Platform
          Row(children: [
            const Icon(Icons.location_on_outlined,
                color: Colors.grey, size: 14),
            const SizedBox(width: 6),
            Text('Platform ${route.platform}',
                style:
                    const TextStyle(fontSize: 12, color: Colors.grey)),
          ]),
        ],
      ),
    );
  }
}
