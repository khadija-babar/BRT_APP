import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'utils/constants.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';

void main() => runApp(const BrtPeshawarApp());

class BrtPeshawarApp extends StatelessWidget {
  const BrtPeshawarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRT Peshawar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const _AuthGate(),
    );
  }
}

/// Checks persisted session (SharedPreferences) on launch –
/// equivalent to Flask's `if 'user_id' in session` check on `/`.
class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: AuthService().isLoggedIn(),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          // Splash / loading
          return const Scaffold(
            backgroundColor: AppColors.primaryGreen,
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ZU',
                      style: TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -4)),
                  SizedBox(height: 10),
                  Text("Let's go Peshawar",
                      style: TextStyle(
                          color: Color(0xFF00A896),
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  SizedBox(height: 40),
                  CircularProgressIndicator(color: Colors.white54),
                ],
              ),
            ),
          );
        }
        return snap.data == true
            ? const DashboardScreen()
            : const LoginScreen();
      },
    );
  }
}
