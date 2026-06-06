import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _controller = TextEditingController();

  Map<String, dynamic>? _weatherData;
  bool _loading = false;

  Future<void> _fetchWeather() async {
    if (_controller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please enter a city/village name")),
      );
      return;
    }

    setState(() {
      _loading = true;
      _weatherData = null; // reset
    });

    try {
      final data = await _weatherService.getWeather(_controller.text);
      setState(() => _weatherData = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Weather fetch failed: $e")),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather Forecast")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter City/Village",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchWeather,
              child: const Text("Get Weather"),
            ),
            const SizedBox(height: 20),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_weatherData != null) ...[
              Text("📍 City: ${_weatherData!['city']}"),
              Text("🌡 Temp: ${_weatherData!['temperature']} °C"),
              Text("💧 Humidity: ${_weatherData!['humidity']}%"),
              Text("☁️ Condition: ${_weatherData!['condition']}"),
            ],
          ],
        ),
      ),
    );
  }
}
