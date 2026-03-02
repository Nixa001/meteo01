class ApiConfig {
  static const String apiKey = '';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static const List<String> villes = [
    'Dakar',
    'Thiès',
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
