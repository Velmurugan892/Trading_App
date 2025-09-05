import 'package:flutter/material.dart';

class MailboxPage extends StatelessWidget {
  const MailboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Example messages (replace with API/DB data later)
    final List<Map<String, String>> mails = [
      {
        "from": "MetaQuotes Ltd.",
        "subject": "You have opened a new account",
        "date": "2025-09-01"
      },
      {
        "from": "Trading Platform",
        "subject": "Market hours notice",
        "date": "2025-08-30"
      },
      {
        "from": "Support",
        "subject": "Password reset confirmation",
        "date": "2025-08-25"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Mailbox"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: mails.length,
        separatorBuilder: (context, index) =>
            const Divider(color: Colors.grey),
        itemBuilder: (context, index) {
          final mail = mails[index];
          return ListTile(
            leading: const Icon(Icons.mail, color: Colors.greenAccent),
            title: Text(
              mail["subject"]!,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: Text(
              mail["from"]!,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            trailing: Text(
              mail["date"]!,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            onTap: () {
              // Open detailed mail view
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MailDetailPage(mail: mail),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class MailDetailPage extends StatelessWidget {
  final Map<String, String> mail;
  const MailDetailPage({super.key, required this.mail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Mail Detail"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              mail["subject"]!,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              "From: ${mail["from"]!}",
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              "Date: ${mail["date"]!}",
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const Divider(color: Colors.grey, height: 30),
            const Text(
              "This is the detailed content of the email.\n\n(You can replace this with actual mail content fetched from backend.)",
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
