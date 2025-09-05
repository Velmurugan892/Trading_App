import 'dart:math';
import '../models/quote.dart';
import '../models/trade.dart';

class TradingService {
  final Random _random = Random();
  List<Quote> _quotes = [
    Quote(symbol: 'EURUSD', bid: 1.1694, ask: 1.1695),
    Quote(symbol: 'GBPUSD', bid: 1.3525, ask: 1.3527),
    Quote(symbol: 'USDCHF', bid: 0.8013, ask: 0.8015),
    Quote(symbol: 'USDJPY', bid: 147.69, ask: 147.71),
    Quote(symbol: 'USDCNH', bid: 7.1408, ask: 7.1430),
    Quote(symbol: 'USDRUB', bid: 79.46, ask: 82.20),
    Quote(symbol: 'AUDUSD', bid: 0.6539, ask: 0.6541),
    Quote(symbol: 'NZDUSD', bid: 0.5886, ask: 0.5888),
    Quote(symbol: 'USDCAD', bid: 1.3753, ask: 1.3755),
    Quote(symbol: 'USDSEK', bid: 9.4103, ask: 9.4170),
  ];

  List<Quote> getQuotes() {
    return List.from(_quotes); // Return a copy to avoid direct modification
  }

  void updateQuotes() {
    for (var quote in _quotes) {
      double change = _random.nextDouble() * 0.001 - 0.0005; // Random change between -0.0005 and 0.0005
      quote.bid += change;
      quote.ask += change;
    }
  }

  List<Trade> getTrades() {
    return [
      Trade(symbol: 'EURUSD', volume: 0.1, type: 'Buy'),
      Trade(symbol: 'GBPUSD', volume: 0.2, type: 'Sell'),
    ];
  }

  // Get dollar-related pairs (symbols ending with USD)
  List<Quote> getDollarRelatedQuotes() {
    return _quotes.where((quote) => quote.symbol.endsWith('USD')).toList();
  }
}