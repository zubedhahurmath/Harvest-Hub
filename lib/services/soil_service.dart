class SoilService {
  // Simple rule-based recommendations
  final Map<String, List<String>> _soilRecommendations = {
  "Black Soil": ["Cotton", "Soybean", "Millets"],
  "Red Soil": ["Groundnut", "Pulses", "Maize"],
  "Alluvial Soil": ["Rice", "Wheat", "Sugarcane"],
  "Laterite Soil": ["Cashew", "Tea", "Coffee"],
  "Desert (Sandy) Soil": ["Bajra", "Jowar", "Cactus farming"],
  "Loamy Soil": ["Vegetables", "Oilseeds", "Paddy"],
  "Clayey Soil": ["Rice", "Sugarcane", "Jute"],
  "Peaty/Marshy Soil": ["Rice", "Jute"],
};


  List<String> getRecommendations(String soilType) {
    return _soilRecommendations[soilType] ?? ["No data available"];
  }

  List<String> getSoilTypes() {
    return _soilRecommendations.keys.toList();
  }
}
