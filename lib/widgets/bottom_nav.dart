import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  BottomNav({required this.selectedIndex, required this.onItemTapped});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.show_chart, color: Color.fromARGB(255, 255, 255, 255)), label: 'Quotes'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart, color: Color.fromARGB(255, 255, 255, 255)), label: 'Charts'),
        BottomNavigationBarItem(icon: Icon(Icons.swap_horiz, color: Color.fromARGB(255, 255, 255, 255)), label: 'Trades'),
        BottomNavigationBarItem(icon: Icon(Icons.history, color: Color.fromARGB(255, 255, 255, 255)), label: 'History'),
        BottomNavigationBarItem(icon: Icon(Icons.settings, color: Color.fromARGB(255, 255, 255, 255)), label: 'Settings'),
      ],
      currentIndex: selectedIndex,
      onTap: onItemTapped,
      selectedItemColor: Color.fromARGB(255, 255, 255, 255), // White for selected item
      unselectedItemColor: Color.fromARGB(255, 255, 255, 255), // White for unselected items
    );
  }
}