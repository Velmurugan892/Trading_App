import 'package:flutter/material.dart';
import '../../core/services/trading_service.dart';

class TradesPage extends StatelessWidget {
  final TradingService _tradingService = TradingService();

  TradesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final trades = _tradingService.getTrades();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Trades"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: trades.isEmpty
          ? const Center(
              child: Text(
                "No active trades",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: trades.length,
              itemBuilder: (context, index) {
                final trade = trades[index];
                return Card(
                  color: Colors.grey[900],
                  margin: const EdgeInsets.symmetric(
                      vertical: 6.0, horizontal: 12.0),
                  child: ListTile(
                    title: Text(
                      trade.symbol,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Volume: ${trade.volume}, Type: ${trade.type}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    leading: Icon(
                      trade.type.toLowerCase() == "buy"
                          ? Icons.trending_up
                          : Icons.trending_down,
                      color: trade.type.toLowerCase() == "buy"
                          ? Colors.greenAccent
                          : Colors.redAccent,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
