class MarketService {
  // Dummy static crop prices (per quintal, in ₹)
  final List<Map<String, dynamic>> _dummyPrices = [
    {"crop": "Rice", "price": 2100},
    {"crop": "Wheat", "price": 2000},
    {"crop": "Maize", "price": 1800},
    {"crop": "Cotton", "price": 6200},
    {"crop": "Groundnut", "price": 5500},
  ];

  Future<List<Map<String, dynamic>>> getMarketPrices() async {
    // Normally, you'd fetch from API using http.get()
    // For now, just return dummy static data
    await Future.delayed(const Duration(seconds: 1)); // simulate loading
    return _dummyPrices;
  }
}
