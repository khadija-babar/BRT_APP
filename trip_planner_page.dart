import 'dart:math';
import 'package:flutter/material.dart';
import '../models/route_model.dart';
import '../utils/constants.dart';

// ──────────────────────────────────────────────────────────────
// Trip Planner Page
// ──────────────────────────────────────────────────────────────
class TripPlannerPage extends StatefulWidget {
  const TripPlannerPage({super.key});

  @override
  State<TripPlannerPage> createState() => _TripPlannerPageState();
}

class _TripPlannerPageState extends State<TripPlannerPage> {
  String? _startStation;
  String? _endStation;

  /// null  → show planner form
  /// list  → show route list
  /// route → show trip detail
  List<BrtRoute>? _foundRoutes;
  BrtRoute? _selectedRoute;

  void _planTrip() {
    if (_startStation == null || _endStation == null) {
      _flash('Please select both stations');
      return;
    }
    if (_startStation == _endStation) {
      _flash('Start and destination cannot be the same');
      return;
    }
    final results = findRoutes(_startStation!, _endStation!);
    if (results.isEmpty) {
      _flash('No direct route found. Please try different stations.');
      return;
    }
    setState(() {
      _foundRoutes = results;
      _selectedRoute = null;
    });
  }

  void _selectRoute(BrtRoute route) =>
      setState(() => _selectedRoute = route);

  void _backToList() => setState(() => _selectedRoute = null);

  void _resetPlanner() => setState(() {
        _foundRoutes = null;
        _selectedRoute = null;
      });

  void _flash(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.primaryGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedRoute != null) {
      return _TripDetailView(
        route: _selectedRoute!,
        start: _startStation!,
        end: _endStation!,
        onBack: _backToList,
      );
    }
    if (_foundRoutes != null) {
      return _RouteListView(
        routes: _foundRoutes!,
        start: _startStation!,
        end: _endStation!,
        onSelect: _selectRoute,
        onReset: _resetPlanner,
      );
    }
    return _PlannerForm(
      startStation: _startStation,
      endStation: _endStation,
      onStartChanged: (v) => setState(() => _startStation = v),
      onEndChanged: (v) => setState(() => _endStation = v),
      onSearch: _planTrip,
    );
  }
}

// ──────────────────────────────────────────────────────────────
// Planner Form
// ──────────────────────────────────────────────────────────────
class _PlannerForm extends StatelessWidget {
  final String? startStation;
  final String? endStation;
  final ValueChanged<String?> onStartChanged;
  final ValueChanged<String?> onEndChanged;
  final VoidCallback onSearch;

  const _PlannerForm({
    required this.startStation,
    required this.endStation,
    required this.onStartChanged,
    required this.onEndChanged,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: _GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(children: [
              Icon(Icons.route, color: AppColors.primaryGreen),
              SizedBox(width: 8),
              Text('Plan Your Trip',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryGreen)),
            ]),
            const SizedBox(height: 28),

            // Start station
            _DropdownField(
              icon: Icons.location_on_outlined,
              label: 'Starting Station',
              value: startStation,
              hint: 'Select Station',
              items: allStations,
              onChanged: onStartChanged,
            ),
            const SizedBox(height: 20),

            // End station
            _DropdownField(
              icon: Icons.flag_outlined,
              label: 'Destination Station',
              value: endStation,
              hint: 'Select Station',
              items: allStations,
              onChanged: onEndChanged,
            ),
            const SizedBox(height: 28),

            ElevatedButton.icon(
              onPressed: onSearch,
              icon: const Icon(Icons.search),
              label: const Text('FIND AVAILABLE BUSES'),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// Route List View (bus-list-container)
// ──────────────────────────────────────────────────────────────
class _RouteListView extends StatelessWidget {
  final List<BrtRoute> routes;
  final String start;
  final String end;
  final ValueChanged<BrtRoute> onSelect;
  final VoidCallback onReset;

  const _RouteListView({
    required this.routes,
    required this.start,
    required this.end,
    required this.onSelect,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(children: [
                Icon(Icons.directions_bus, color: AppColors.primaryGreen),
                SizedBox(width: 8),
                Text('Available Routes',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryGreen)),
              ]),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.accentTeal,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                    '${routes.length} route${routes.length > 1 ? 's' : ''} available',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          ...routes.map((route) {
            final stops = route.stopCount(start, end);
            final fare = route.estimatedFare(start, end);
            return _BusOptionCard(
              route: route,
              stops: stops,
              fare: fare,
              start: start,
              end: end,
              onTap: () => onSelect(route),
            );
          }),

          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.arrow_back,
                color: AppColors.primaryGreen),
            label: const Text('Change Stations',
                style: TextStyle(color: AppColors.primaryGreen)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primaryGreen),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }
}

class _BusOptionCard extends StatelessWidget {
  final BrtRoute route;
  final int stops;
  final int fare;
  final String start;
  final String end;
  final VoidCallback onTap;

  const _BusOptionCard({
    required this.route,
    required this.stops,
    required this.fare,
    required this.start,
    required this.end,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: const Border(
            left: BorderSide(color: AppColors.accentTeal, width: 4),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(18),
                blurRadius: 14,
                offset: const Offset(0, 4))
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(route.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: AppColors.primaryGreen)),
                  const SizedBox(height: 5),
                  Row(children: [
                    const Icon(Icons.location_pin,
                        size: 13, color: Colors.grey),
                    const SizedBox(width: 4),
                    Flexible(
                        child: Text('$stops stops • $start → $end',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey))),
                  ]),
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.confirmation_number_outlined,
                        size: 13, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text('Estimated fare: PKR $fare',
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey)),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(6)),
                  child: Text('Platform ${route.platform}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 6),
                Row(children: [
                  const Icon(Icons.access_time,
                      size: 13, color: AppColors.accentTeal),
                  const SizedBox(width: 4),
                  Text('Every ${route.headway}',
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.accentTeal,
                          fontWeight: FontWeight.w600)),
                ]),
              ],
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: AppColors.primaryGreen),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// Trip Detail View (trip-detail-card)
// ──────────────────────────────────────────────────────────────
class _TripDetailView extends StatelessWidget {
  final BrtRoute route;
  final String start;
  final String end;
  final VoidCallback onBack;

  const _TripDetailView({
    required this.route,
    required this.start,
    required this.end,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final stops = route.stopCount(start, end);
    final fare = route.estimatedFare(start, end);
    final distance = (stops * 1.5).toStringAsFixed(1);
    final travelTime = stops * 2 + Random().nextInt(5);

    final headwayParts = route.headway.split('-');
    final minH = int.tryParse(headwayParts[0]) ?? 5;
    final maxH = int.tryParse(headwayParts.length > 1
            ? headwayParts[1].replaceAll(' min', '')
            : headwayParts[0].replaceAll(' min', '')) ??
        minH;
    final nextBusMin = minH + Random().nextInt((maxH - minH + 1).clamp(1, 20));
    final nextBusTime =
        DateTime.now().add(Duration(minutes: nextBusMin));
    final etaLabel =
        'Next bus in $nextBusMin min (${nextBusTime.hour.toString().padLeft(2, '0')}:${nextBusTime.minute.toString().padLeft(2, '0')})';

    final stationSlice = route.getStopsBetween(start, end);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header row
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFFF5F7FA), Color(0xFFC3CFE2)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(route.name,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryGreen)),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time,
                          color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Text(etaLabel,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Stats grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.2,
            children: [
              _StatItem(
                  icon: Icons.access_time_outlined,
                  label: 'Travel Time',
                  value: '$travelTime min'),
              _StatItem(
                  icon: Icons.location_pin,
                  label: 'Stops',
                  value: '$stops stops'),
              _StatItem(
                  icon: Icons.confirmation_number_outlined,
                  label: 'Fare',
                  value: 'PKR $fare'),
              _StatItem(
                  icon: Icons.directions_walk_outlined,
                  label: 'Distance',
                  value: '$distance km'),
            ],
          ),
          const SizedBox(height: 16),

          // Timeline
          _GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(children: [
                  Icon(Icons.format_list_numbered,
                      color: AppColors.primaryGreen, size: 18),
                  SizedBox(width: 8),
                  Text('Your Journey Stops',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: AppColors.primaryGreen)),
                ]),
                const SizedBox(height: 16),
                ...stationSlice.asMap().entries.map((e) {
                  final i = e.key;
                  final station = e.value;
                  final isFirst = i == 0;
                  final isLast = i == stationSlice.length - 1;
                  return _StationTimelineItem(
                    name: station,
                    isFirst: isFirst,
                    isLast: isLast,
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back, color: Colors.grey),
            label: const Text('View Other Options',
                style: TextStyle(color: Colors.grey)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.grey),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatItem(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.accentTeal, size: 22),
          const SizedBox(height: 4),
          Text(label,
              style:
                  const TextStyle(color: AppColors.primaryGreen, fontSize: 11)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Color(0xFF333333))),
        ],
      ),
    );
  }
}

class _StationTimelineItem extends StatelessWidget {
  final String name;
  final bool isFirst;
  final bool isLast;
  const _StationTimelineItem(
      {required this.name, this.isFirst = false, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    Color dotColor = AppColors.primaryGreen;
    Widget? badge;
    if (isFirst) {
      dotColor = const Color(0xFF4CAF50);
      badge = const _Badge(label: 'START', bg: Color(0xFFE8F5E9), fg: Color(0xFF2E7D32));
    } else if (isLast) {
      dotColor = const Color(0xFFF44336);
      badge = const _Badge(label: 'END', bg: Color(0xFFFFEBEE), fg: Color(0xFFC62828));
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 26,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                if (!isLast)
                  Positioned.fill(
                    top: 10,
                    child: Center(
                      child: Container(
                          width: 3, color: AppColors.accentTeal),
                    ),
                  ),
                Positioned(
                  top: 8,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  Expanded(
                      child: Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF333333)))),
                  if (badge != null) ...[const SizedBox(width: 8), badge],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const _Badge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Text(label,
            style: TextStyle(
                fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
      );
}

class _DropdownField extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
    required this.icon,
    required this.label,
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Icon(icon, size: 16, color: AppColors.primaryGreen),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(
                  color: AppColors.primaryGreen,
                  fontWeight: FontWeight.w600,
                  fontSize: 14)),
        ]),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          hint: Text(hint),
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFFE0E0E0), width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFFE0E0E0), width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                  color: AppColors.primaryGreen, width: 2),
            ),
          ),
          items: items
              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(242),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(18),
                blurRadius: 24,
                offset: const Offset(0, 8))
          ],
        ),
        child: child,
      );
}
