import 'package:flutter/material.dart';
import '../services/recommendation_service.dart';
import '../services/weather_service.dart';

class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  final RecommendationService _recommendationService = RecommendationService();
  final WeatherService _weatherService = WeatherService();

  String? _selectedSoil;
  String? _bestCrop;
  Map<String, dynamic>? _weatherData;

  bool _loadingWeather = false;
  final TextEditingController _cityController = TextEditingController();

  // Dummy market prices for now
  Map<String, int> _marketPrices = {
    "Rice": 2100,
    "Wheat": 2000,
    "Cotton": 6200,
    "Groundnut": 5500,
    "Maize": 1800,
    "Soybean": 3200,
  };

  final List<String> soilTypes = [
    "Black Soil",
    "Red Soil",
    "Alluvial Soil",
    "Laterite Soil",
    "Desert (Sandy) Soil",
    "Loamy Soil",
    "Clayey Soil",
    "Peaty/Marshy Soil",
  ];

  Future<void> _fetchWeather() async {
    if (_cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a city/village name")),
      );
      return;
    }

    setState(() {
      _loadingWeather = true;
      _weatherData = null; // reset
      _bestCrop = null;
    });

    try {
      final data = await _weatherService.getWeather(_cityController.text);
      setState(() => _weatherData = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Weather fetch failed: $e")),
      );
    } finally {
      setState(() => _loadingWeather = false);
    }
  }

  void _generateRecommendation() {
    if (_selectedSoil != null && _weatherData != null) {
      final crop = _recommendationService.recommendCrop(
        soilType: _selectedSoil!,
        temperature: _weatherData!["temperature"].toDouble(),
        rainfall: (_weatherData!["humidity"] * 10).toDouble(), // humidity ~ rainfall approx
        marketPrices: _marketPrices,
      );
      setState(() {
        _bestCrop = crop;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please fetch weather and select soil type")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crop Recommendation")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter your City/Village:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "e.g. Guntur, Hyderabad",
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _fetchWeather,
                  child: const Text("Get Weather"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_loadingWeather) const Center(child: CircularProgressIndicator()),
            if (_weatherData != null) ...[
              Text("📍 City: ${_weatherData!['city']}"),
              Text("🌡 Temperature: ${_weatherData!['temperature']} °C"),
              Text("💧 Humidity: ${_weatherData!['humidity']}%"),
              Text("☁️ Condition: ${_weatherData!['condition']}"),
              const Divider(height: 30),
            ],
            DropdownButtonFormField<String>(
              value: _selectedSoil,
              items: soilTypes.map((soil) {
                return DropdownMenuItem(
                  value: soil,
                  child: Text(soil),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedSoil = value),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Choose soil type",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateRecommendation,
              child: const Text("Get Best Crop"),
            ),
            const SizedBox(height: 20),
            if (_bestCrop != null) ...[
              const Text("🌱 Recommended Crop:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.agriculture, color: Colors.green),
  
                  title: Text(_bestCrop!,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      "Based on Soil: $_selectedSoil, Weather: ${_weatherData!['temperature']}°C & ${_weatherData!['humidity']}% humidity, Market prices"),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
