import 'soil_service.dart';

class RecommendationService {
  final SoilService _soilService = SoilService();

  // Simple logic: pick crop based on soil + weather + market price
  String recommendCrop({
    required String soilType,
    required double temperature,
    required double rainfall, // mm per season (dummy value for now)
    required Map<String, int> marketPrices,
  }) {
    // 1. Get possible crops for the soil
    List<String> crops = _soilService.getRecommendations(soilType);

    // 2. Filter based on weather (very basic rules)
    crops = crops.where((crop) {
      if (temperature > 30 && crop == "Wheat") return false; // Wheat needs cooler climate
      if (rainfall < 500 && crop == "Rice") return false; // Rice needs water
      return true;
    }).toList();

    // 3. Pick the one with highest market price (if available)
    String bestCrop = crops.first;
    int bestPrice = 0;

    for (var crop in crops) {
      if (marketPrices.containsKey(crop)) {
        if (marketPrices[crop]! > bestPrice) {
          bestCrop = crop;
          bestPrice = marketPrices[crop]!;
        }
      }
    }

    return bestCrop;
  }
}
