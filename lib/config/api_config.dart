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

  //url de l'API pour une ville donne
  static String buildUrl(String ville) {
    return '$baseUrl?q=$ville&appid=$apiKey&units=metric&lang=fr';
  }
}
