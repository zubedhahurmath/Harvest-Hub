import 'package:flutter/material.dart';
import 'market_screen.dart';
import 'weather_screen.dart';
import 'soil_screen.dart';
import 'recommendation_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Harvest Hub")),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _buildCard(context, "Market Prices", Icons.price_change, const MarketScreen()),
          _buildCard(context, "Weather", Icons.cloud, const WeatherScreen()),
          _buildCard(context, "Soil Data", Icons.grass, const SoilScreen()),
          _buildCard(context, "Crop Recommendation", Icons.agriculture, const RecommendationScreen()),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, String title, IconData icon, Widget screen) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Colors.green),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
