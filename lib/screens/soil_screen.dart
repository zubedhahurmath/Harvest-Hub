import 'package:flutter/material.dart';
import '../services/soil_service.dart';

class SoilScreen extends StatefulWidget {
  const SoilScreen({super.key});

  @override
  State<SoilScreen> createState() => _SoilScreenState();
}

class _SoilScreenState extends State<SoilScreen> {
  final SoilService _soilService = SoilService();
  String? _selectedSoil;
  List<String> _recommendations = [];

  void _getRecommendations() {
    if (_selectedSoil != null) {
      setState(() {
        _recommendations = _soilService.getRecommendations(_selectedSoil!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final soilTypes = _soilService.getSoilTypes();

    return Scaffold(
      appBar: AppBar(title: const Text("Soil Recommendations")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Soil Type:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedSoil,
              items: soilTypes.map((soil) {
                return DropdownMenuItem(
                  value: soil,
                  child: Text(soil),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => _selectedSoil = value);
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Choose soil type",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getRecommendations,
              child: const Text("Get Crop Recommendations"),
            ),
            const SizedBox(height: 20),
            if (_recommendations.isNotEmpty) ...[
              const Text(
                "Recommended Crops:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ..._recommendations.map((crop) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.eco, color: Colors.green),
                      title: Text(crop),
                    ),
                  )),
            ]
          ],
        ),
      ),
    );
  }
}
