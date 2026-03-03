import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String get apiKey => dotenv.env['OPENWEATHER_API_KEY'] ?? '';

  static const List<String> villes = [
    'Dakar',
    'Thies',
    'Saint-Louis',
    'Ziguinchor',
    'Kaolack',
  ];

  static Uri buildUri(String ville) {
    return Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': ville,
      'appid': apiKey,
      'units': 'metric',
      'lang': 'fr',
    });
  }
}
