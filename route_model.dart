class BrtRoute {
  final String id;
  final String name;
  final List<String> stations;
  final String headway;
  final String platform;
  final int farePerStop;

  const BrtRoute({
    required this.id,
    required this.name,
    required this.stations,
    required this.headway,
    required this.platform,
    required this.farePerStop,
  });

  /// Returns all stops between [start] and [end], inclusive, in travel order.
  List<String> getStopsBetween(String start, String end) {
    final si = stations.indexOf(start);
    final ei = stations.indexOf(end);
    if (si == -1 || ei == -1) return [];
    final slice = stations.sublist(
      si < ei ? si : ei,
      (si < ei ? ei : si) + 1,
    );
    return si > ei ? slice.reversed.toList() : slice;
  }

  int stopCount(String start, String end) {
    final si = stations.indexOf(start);
    final ei = stations.indexOf(end);
    if (si == -1 || ei == -1) return 0;
    return (si - ei).abs();
  }

  int estimatedFare(String start, String end) =>
      stopCount(start, end) * farePerStop;
}

// ────────────────────────────────────────────
// All BRT Peshawar routes – identical to the
// JavaScript `routes` array in dashboard.html
// ────────────────────────────────────────────
final List<BrtRoute> brtRoutes = [
  const BrtRoute(
    id: 'ER01',
    name: 'ER-01: Chamkani to Kharkhano',
    headway: '4-6 min',
    platform: '3',
    farePerStop: 10,
    stations: [
      'Chamkani',
      'Sardar Garhi',
      'Lahore Adda',
      'Hashtnagri',
      'Malik Saad Shaheed',
      'Khyber Bazar',
      'Dabgari Gardens',
      'Saddar Bazar',
      'University of Peshawar',
      'Mall of Hayatabad',
      'Karkhano Market',
    ],
  ),
  const BrtRoute(
    id: 'SR02',
    name: 'SR-02: Chamkani to Kharkhano (Full)',
    headway: '5-6 min',
    platform: '1',
    farePerStop: 10,
    stations: [
      'Chamkani',
      'Sardar Garhi',
      'Chughal Pura',
      'Faisal Colony',
      'Old Haji Camp',
      'Lahore Adda',
      'Gulbahar Chowk',
      'Hashtnagri',
      'Malik Saad Shaheed',
      'Khyber Bazar',
      'Shoba Bazar',
      'Dabgari Gardens',
      'Railway Station',
      'FC Chowk',
      'Saddar Bazar',
      'Mall Road',
      'Tehkal Payyan',
      'Tehkal Bala',
      'Abdara Road',
      'University Town',
      'University of Peshawar',
      'Islamia College',
      'Board Bazar',
      'Mall of Hayatabad',
      'Bab-e-Peshawar',
      'Hayatabad Phase 3',
      'Tatara Park',
      'PDA',
      'Hospital Chowk',
      'Karkhano Market',
    ],
  ),
  const BrtRoute(
    id: 'DR03A',
    name: 'DR-03A: Dabgari Gardens to Kohat Adda',
    headway: '5-10 min',
    platform: '3',
    farePerStop: 10,
    stations: [
      'Dabgari Gardens',
      'Shaheed Saqib Ghani School',
      'Civil Quarters',
      'Bhana Marri',
      'Civil Colony',
      'Technical College',
      'Landi Arbab',
      'Ghari Qamar Din',
      'Gulshan Rehman Colony',
      'Kohat Adda',
    ],
  ),
  const BrtRoute(
    id: 'DR03B',
    name: 'DR-03B: Malik Saad Shaheed to Shah Alam Pul',
    headway: '7-10 min',
    platform: '4',
    farePerStop: 10,
    stations: [
      'Malik Saad Shaheed',
      'Bacha Khan Chowk',
      'Shahi Bagh',
      'Eid Gah',
      'Charsadda Adda',
      'Shaheed Tehseen Chowk',
      'Budhni Pul',
      'Nishat Mill',
      'Landey Sarrak',
      'Shero Jhangi',
      'Habib Abad',
      'Ibrahim Abad',
      'Bakhshu Pul',
      'Muslim Abad',
      'Nasapa',
      'Nasapa Bala',
      'Sugar Mill',
      'Sewan',
      'Faqeer Abad',
      'Khazana',
      'Tauda',
      'Wahid Ghari',
      'Shah Alam Pul',
    ],
  ),
  const BrtRoute(
    id: 'DR05',
    name: 'DR-05: Mall of Hayatabad to Phase 6',
    headway: '10-15 min',
    platform: '3',
    farePerStop: 10,
    stations: [
      'Mall of Hayatabad',
      'Bakht Khan Market',
      'Basharat Market',
      'Yousafzai Market',
      'Ring Road Bridge',
      'Itwar Bazar',
      'Achini',
      'Shalman Park',
      'Phase 6 Terminal',
    ],
  ),
  const BrtRoute(
    id: 'DR06',
    name: 'DR-06: Mall of Hayatabad to Phase 7',
    headway: '8-15 min',
    platform: '2',
    farePerStop: 10,
    stations: [
      'Mall of Hayatabad',
      'Bab-e-Peshawar',
      'Hayatabad Phase 3',
      'Bagh-e-Naran',
      'Iqra University',
      'Itwar Bazar',
      'Zarghuni Masjid',
      'Lalazar',
      'Malik Saad Market',
      'Rehman Baba Market',
      'Haji Camp',
      'Judicial Complex',
      'Madrassa',
      'Football Ground',
      'IMSciences',
      'Phase 7 Terminal',
    ],
  ),
  const BrtRoute(
    id: 'DR07',
    name: 'DR-07: Karkhano Market to Phase 7',
    headway: '15 min',
    platform: '2',
    farePerStop: 10,
    stations: [
      'Karkhano Market',
      'Karkhano Chowk',
      'TEVTA',
      'Fort',
      'Industrial Estate',
      'Fast University',
      'Shamali Market',
      'Lalazar',
      'Zarghuni Masjid',
      'Deans Heights',
      'Phase 7 Chowk',
      'Gol Chowk',
      'Bangash Market',
      'Phase 7 Terminal',
    ],
  ),
  const BrtRoute(
    id: 'SR08',
    name: 'SR-08: Gulbahar Chowk to Mall of Hayatabad',
    headway: '4-6 min',
    platform: '2',
    farePerStop: 10,
    stations: [
      'Gulbahar Chowk',
      'Hashtnagri',
      'Malik Saad Shaheed',
      'Khyber Bazar',
      'Shoba Bazar',
      'Dabgari Gardens',
      'Railway Station',
      'FC Chowk',
      'Saddar Bazar',
      'Mall Road',
      'Tehkal Payyan',
      'Tehkal Bala',
      'Abdara Road',
      'University Town',
      'University of Peshawar',
      'Islamia College',
      'Board Bazar',
      'Mall of Hayatabad',
    ],
  ),
  const BrtRoute(
    id: 'ER09',
    name: 'ER-09: Gulbahar Chowk to Phase 6',
    headway: '5-6 min',
    platform: '2',
    farePerStop: 10,
    stations: [
      'Gulbahar Chowk',
      'Malik Saad Shaheed',
      'Dabgari Gardens',
      'Saddar Bazar',
      'Abdara Road',
      'University of Peshawar',
      'Board Bazar',
      'Basharat Market',
      'Yousafzai Market',
      'Ring Road Bridge',
      'Zarghuni Masjid',
      'Gol Chowk',
      'Nawab Market',
      'Phase 6 Terminal',
    ],
  ),
  const BrtRoute(
    id: 'ER10',
    name: 'ER-10: Hospital Chowk to Kohat Adda',
    headway: '4-6 min',
    platform: '2',
    farePerStop: 10,
    stations: [
      'Hospital Chowk',
      'Hayatabad Phase 3',
      'Mall of Hayatabad',
      'University of Peshawar',
      'Tehkal Payyan',
      'Saddar Bazar',
      'Bhana Marri',
      'Technical College',
      'Ghari Qamar Din',
      'Kohat Adda',
    ],
  ),
];

/// Sorted, deduplicated list of all stations across all routes.
final List<String> allStations =
    brtRoutes.expand((r) => r.stations).toSet().toList()..sort();

/// Find routes that serve both [start] and [end].
List<BrtRoute> findRoutes(String start, String end) => brtRoutes
    .where((r) => r.stations.contains(start) && r.stations.contains(end))
    .toList();
