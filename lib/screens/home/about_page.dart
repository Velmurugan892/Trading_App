import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("About"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            // App Logo
            Center(
              child: Image.asset(
                "assets/logo.jpg", // add MT5-like logo in assets
                height: 100,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "MetaTrader 5",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Build 5032",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Rate Experience
            ListTile(
              title: const Text("Rate your experience",
                  style: TextStyle(color: Colors.white)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                  (index) => const Icon(Icons.star, color: Colors.yellow),
                ),
              ),
            ),
            const Divider(color: Colors.grey),

            // User Guide
            const ListTile(
              title: Text("User guide", style: TextStyle(color: Colors.white)),
              trailing: Icon(Icons.chevron_right, color: Colors.grey),
            ),
            const Divider(color: Colors.grey),

            // Contact Developer
            const ListTile(
              title:
                  Text("Contact Developer", style: TextStyle(color: Colors.white)),
              trailing: Icon(Icons.chevron_right, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
