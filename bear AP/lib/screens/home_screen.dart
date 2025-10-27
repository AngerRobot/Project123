
import 'package:flutter/material.dart';
import '../widgets/currency_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencies = [
      {'name': 'Bitcoin', 'symbol': 'BTC', 'value': '67,320.50'},
      {'name': 'Tether', 'symbol': 'USDT', 'value': '1.00'},
      {'name': 'US Dollar', 'symbol': 'USD', 'value': '1.00'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('CryptoBear', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF0F0F1A),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF141E30), Color(0xFF243B55)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: currencies.length,
          itemBuilder: (context, index) {
            return CurrencyCard(
              name: currencies[index]['name']!,
              symbol: currencies[index]['symbol']!,
              value: currencies[index]['value']!,
            );
          },
        ),
      ),
    );
  }
}
