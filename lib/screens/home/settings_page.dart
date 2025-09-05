import 'package:flutter/material.dart';
import 'package:metatrader_5/screens/auth/login_page.dart';
import 'about_page.dart';


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedLanguage = "English"; // Default language

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final languages = ["English", "தமிழ் (Tamil)", "हिन्दी (Hindi)", "తెలుగు (Telugu)", "বাংলা (Bengali)"];
        return ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Choose Language",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ...languages.map((lang) => ListTile(
                  title: Text(lang, style: const TextStyle(color: Colors.white)),
                  trailing: _selectedLanguage == lang
                      ? const Icon(Icons.check, color: Colors.greenAccent)
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedLanguage = lang;
                    });
                    Navigator.pop(context); // Close the bottom sheet
                  },
                )),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),

          // --- Profile Section ---
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: const Text(
              "John Doe",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            subtitle: const Text(
              "Trading Account: 12345678",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            trailing: const Icon(Icons.edit, color: Colors.white),
            onTap: () {
              // Navigate to Profile Edit Page
            },
          ),
          const Divider(color: Colors.grey),

          // --- Notifications Switch ---
          SwitchListTile(
            value: true,
            onChanged: (val) {},
            activeColor: Colors.greenAccent,
            title: const Text("Push Notifications",
                style: TextStyle(color: Colors.white)),
          ),

          // --- Dark Mode Switch ---
          SwitchListTile(
            value: true,
            onChanged: (val) {},
            activeColor: Colors.greenAccent,
            title: const Text("Dark Mode",
                style: TextStyle(color: Colors.white)),
          ),

          const Divider(color: Colors.grey),

          // --- Language ---
          ListTile(
            leading: const Icon(Icons.language, color: Colors.white),
            title: const Text("Language",
                style: TextStyle(color: Colors.white)),
            trailing: Text(_selectedLanguage,
                style: const TextStyle(color: Colors.grey)),
            onTap: _showLanguagePicker,
          ),

          // --- Security ---
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.white),
            title: const Text("Security",
                style: TextStyle(color: Colors.white)),
            trailing:
                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            onTap: () {
              // Navigate to Security Page
            },
          ),

          // --- About ---
          ListTile(
            leading: const Icon(Icons.info, color: Colors.white),
            title:
                const Text("About", style: TextStyle(color: Colors.white)),
            trailing:
                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),

          // --- Logout ---
          const Divider(color: Colors.grey),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title:
                const Text("Logout", style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
