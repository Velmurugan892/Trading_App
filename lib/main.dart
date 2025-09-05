import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/services/auth_service.dart';
import 'screens/auth/login_page.dart';
import 'screens/home/home_page.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize AuthService
  final authService = AuthService();

  runApp(
    ChangeNotifierProvider<AuthService>.value(
      value: authService,
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return MaterialApp(
      title: 'Trading App',
      theme: appTheme,
      // Show HomePage if already logged in, otherwise LoginPage
      home: authService.isLoggedIn ? HomePage() : LoginPage(),
    );
  }
}
