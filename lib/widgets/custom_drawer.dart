import 'package:flutter/material.dart';
import '../screens/home/manage_accounts_page.dart';
import '../screens/home/trades_page.dart';
import '../screens/home/news_page.dart';
import '../screens/home/mailbox_page.dart';
import '../screens/home/journal_page.dart';
import '../screens/home/settings_page.dart';
import '../screens/home/economic_calendar_page.dart';
import '../screens/home/traders_community_page.dart';
import '../screens/home/mql5_algo_trading_page.dart';
import '../screens/home/user_guide_page.dart';
import '../screens/home/about_page.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.grey[900]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, color: Colors.white, size: 32),
                ),
                SizedBox(height: 12),
                Text(
                  'Vel Murugan',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  '96041480 - MetaQuotes-D...',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.manage_accounts,
            title: "Manage accounts",
            page:  ManageAccountsPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.show_chart,
            title: "Trade",
            page: TradesPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.newspaper,
            title: "News",
            page:  NewsPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.mail,
            title: "Mailbox",
            trailing: _badge("8", Colors.red),
            page: const MailboxPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.book,
            title: "Journal",
            page: const JournalPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings,
            title: "Settings",
            page: const SettingsPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.calendar_today,
            title: "Economic calendar",
            trailing: _badge("Ads", Colors.blue),
            page:  EconomicCalendarPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.group,
            title: "Traders Community",
            page:  TradersCommunityPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.code,
            title: "MQL5 Algo Trading",
            page:  Mql5AlgoTradingPage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.help,
            title: "User guide",
            page: UserGuidePage(),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.info,
            title: "About",
            page: const AboutPage(),
          ),
        ],
      ),
    );
  }

  /// Reusable drawer item widget
  Widget _buildDrawerItem(BuildContext context,
      {required IconData icon,
      required String title,
      required Widget page,
      Widget? trailing}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: trailing,
      onTap: () {
        Navigator.pop(context); // close drawer
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }

  /// Small badge widget (for unread count or "Ads")
  static Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
