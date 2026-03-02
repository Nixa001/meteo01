// Lancer avec : dart run lib/test_api.dart

import 'services/weather_service.dart';

void main() async {
  final service = WeatherService();

  // Test 1 : une seule ville
  print('Test 1 – Dakar :');
  try {
    final meteo = await service.getMeteoVille('Dakar');
    print('  ${meteo.ville} → ${meteo.temperature}°C, ${meteo.description}');
  } catch (e) {
    print('  Erreur : $e');
  }

  // Test 2 : toutes les villes
  print('\nTest 2 – Les 5 villes :');
  try {
    final liste = await service.getMeteoToutesVilles();
    for (final meteo in liste) {
      print('  ${meteo.ville} → ${meteo.temperature}°C, ${meteo.description}');
    }
  } catch (e) {
    print('  Erreur : $e');
  }
}
