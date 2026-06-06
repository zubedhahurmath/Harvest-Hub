import 'package:flutter/material.dart';
import '../services/market_service.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final MarketService _marketService = MarketService();
  List<Map<String, dynamic>>? _prices;
  bool _loading = false;

  Future<void> _fetchPrices() async {
    setState(() => _loading = true);
    final data = await _marketService.getMarketPrices();
    setState(() {
      _prices = data;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchPrices(); // auto-load on screen open
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Market Prices")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _prices == null
                ? const Center(child: Text("No data available"))
                : ListView.builder(
                    itemCount: _prices!.length,
                    itemBuilder: (context, index) {
                      final item = _prices![index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.agriculture, color: Colors.green),
                          title: Text(item["crop"]),
                          trailing: Text("₹${item["price"]}/quintal",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
