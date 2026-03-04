import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/weather_model.dart';

class WeatherService {
  // recupere les donees d'une ville
  Future<WeatherModel> getMeteoVille(String ville) async {
    final url = ApiConfig.buildUri(ville);
    final reponse = await http.get(url);

    if (reponse.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(reponse.body));
    } else {
      throw Exception('Erreur API pour "$ville" – Code : ${reponse.statusCode}');
    }
  }

  Future<List<WeatherModel>> getMeteoToutesVilles() async {
    final appels = ApiConfig.villes.map((ville) => getMeteoVille(ville)).toList();
    return Future.wait(appels);
  }
}
