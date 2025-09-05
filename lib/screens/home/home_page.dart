import 'package:flutter/material.dart';
import 'package:metatrader_5/screens/auth/login_page.dart';
import 'package:provider/provider.dart';
import '../../core/services/auth_service.dart';
import '../home/quotes_page.dart';
import '../home/charts_page.dart';
import '../home/trades_page.dart';
import '../home/history_page.dart';
import '../home/settings_page.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/custom_drawer.dart';  // Added import for drawer

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    QuotesPage(),
    ChartsPage(),
    TradesPage(),
    HistoryPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Trading App'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              authService.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
          ),
        ],
      ),
      drawer: CustomDrawer(),  // Added the drawer here
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNav(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}