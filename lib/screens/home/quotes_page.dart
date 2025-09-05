import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  List<dynamic> _quotes = [];
  late Timer _timer;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchQuotes(); // load once immediately

    // Update quotes every 2 seconds
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      _fetchQuotes();
    });
  }

  Future<void> _fetchQuotes() async {
    try {
      final response = await http.get(
        Uri.parse("http://127.0.0.1:5000/quotes"), // Flask API
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _quotes = data;
          _isLoading = false;
        });
      } else {
        debugPrint("Failed to load quotes: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error fetching quotes: $e");
    }
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel timer to prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotes'),
        backgroundColor: Colors.grey[850],
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Add new symbol
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Edit symbols
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _quotes.length,
              itemBuilder: (context, index) {
                final quote = _quotes[index];
                final double bid = double.tryParse("${quote['price']}") ?? 0.0;
                final double ask = bid + 0.0020; // fake spread for now

                // simplified percentage change
                final double prevBid = bid - 0.001;
                final double changePercent =
                    ((bid - prevBid) / prevBid) * 100;
                final String changeText =
                    '${(changePercent * 10).toStringAsFixed(0)} -${changePercent.toStringAsFixed(2)}%';
                final Color changeColor =
                    changePercent < 0 ? Colors.red : Colors.green;

                final String time =
                    "07:00:10 H:${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second}";

                return ListTile(
                  leading: Text(
                    time,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            quote['symbol'] ?? "",
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16),
                          ),
                          Text(
                            changeText,
                            style: TextStyle(
                                color: changeColor, fontSize: 12),
                          ),
                        ],
                      ),

                      // Right side
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                bid.toStringAsFixed(4),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                ask.toStringAsFixed(4),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ],
                          ),
                          Text(
                            'L:${(bid - 0.05).toStringAsFixed(6)} H:${(ask + 0.05).toStringAsFixed(6)}',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
