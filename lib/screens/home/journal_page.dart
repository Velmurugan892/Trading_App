import 'package:flutter/material.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Example log entries
    final List<Map<String, String>> logs = [
      {"time": "09:30", "msg": "Connected to server"},
      {"time": "09:32", "msg": "EURUSD buy order executed"},
      {"time": "09:35", "msg": "GBPUSD sell order executed"},
      {"time": "10:00", "msg": "Disconnected"},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Journal"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: logs.length,
        separatorBuilder: (context, index) =>
            const Divider(color: Colors.grey),
        itemBuilder: (context, index) {
          final log = logs[index];
          return ListTile(
            leading: Icon(Icons.access_time, color: Colors.blue.shade300),
            title: Text(
              log["msg"]!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: Text(
              log["time"]!,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          );
        },
      ),
    );
  }
}
