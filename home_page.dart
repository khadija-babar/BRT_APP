import 'package:flutter/material.dart';
import '../utils/constants.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          // Hero card (glass-card hero-card)
          _GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.directions_bus,
                        color: AppColors.primaryGreen, size: 28),
                    SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        'Welcome to BRT Peshawar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  'The Zu App is a public transit application designed to assist '
                  'the passengers availing the BRT services in Peshawar. The '
                  'transit application includes all the information you need to '
                  'plan your journey.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF555555),
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Features grid (auto wraps on narrow screens)
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              _FeatureCard(
                icon: Icons.map_outlined,
                title: 'Trip Planning',
                description:
                    'Compare multiple routes and select the best option for your journey',
              ),
              _FeatureCard(
                icon: Icons.access_time_outlined,
                title: 'Live Tracking',
                description:
                    'Track bus arrivals and get accurate ETA for your station',
              ),
              _FeatureCard(
                icon: Icons.people_outline,
                title: 'Capacity Check',
                description:
                    'Check bus occupancy levels before you board',
              ),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: _GlassCard(
        child: Column(
          children: [
            Icon(icon, size: 48, color: AppColors.primaryGreen),
            const SizedBox(height: 12),
            Text(title,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryGreen)),
            const SizedBox(height: 8),
            Text(description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13, color: Color(0xFF666666), height: 1.5)),
          ],
        ),
      ),
    );
  }
}

/// White frosted card matching .glass-card
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(242),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(128)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
