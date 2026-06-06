import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "64105466e670575adb371e15b6d01863"; // replace with your OpenWeatherMap key

  Future<Map<String, dynamic>> getWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return {
        "city": data["name"],
        "temperature": data["main"]["temp"],
        "humidity": data["main"]["humidity"],
        "condition": data["weather"][0]["description"],
      };
    } else {
      throw Exception(
          "Weather API failed (status: ${response.statusCode}) — check API key or city name");
    }
  }
}
