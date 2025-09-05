import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:candlesticks/candlesticks.dart';

class ChartsPage extends StatefulWidget {
  @override
  _ChartsPageState createState() => _ChartsPageState();
}

class _ChartsPageState extends State<ChartsPage> {
  late Timer _timer;
  final Random _random = Random();
  List<Candle> _candles = [];

  @override
  void initState() {
    super.initState();
    _generateInitialData();

    // Update every 2 seconds
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      _updateData();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  /// Generate initial 30 candles
  void _generateInitialData() {
    double basePrice = 1.1700;
    List<Candle> candles = [];

    for (int i = 0; i < 30; i++) {
      double open = basePrice + (_random.nextDouble() - 0.5) * 0.002;
      double close = open + (_random.nextDouble() - 0.5) * 0.002;
      double high = max(open, close) + _random.nextDouble() * 0.001;
      double low = min(open, close) - _random.nextDouble() * 0.001;

      candles.add(
        Candle(
          date: DateTime.now().subtract(Duration(minutes: 30 - i)),
          open: open,
          high: high,
          low: low,
          close: close,
          volume: _random.nextDouble() * 1000,
        ),
      );

      basePrice = close;
    }

    setState(() {
      _candles = candles;
    });
  }

  /// Update chart with new candle
  void _updateData() {
    if (_candles.isEmpty) return;

    Candle lastCandle = _candles.last;
    double newClose =
        lastCandle.close + (_random.nextDouble() - 0.5) * 0.002;
    double newHigh = max(lastCandle.high, newClose);
    double newLow = min(lastCandle.low, newClose);

    Candle updatedCandle = Candle(
      date: lastCandle.date.add(const Duration(minutes: 1)),
      open: lastCandle.close,
      high: newHigh,
      low: newLow,
      close: newClose,
      volume: _random.nextDouble() * 1000,
    );

    setState(() {
      _candles.add(updatedCandle);
      if (_candles.length > 50) {
        _candles.removeAt(0); // Keep chart size limited
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: GestureDetector(
          onTap: () {},
          child: const Text(
            "EURUSD · M5",
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _generateInitialData,
          ),
        ],
      ),
      body: _candles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Candlesticks(candles: _candles),
    );
  }
}
