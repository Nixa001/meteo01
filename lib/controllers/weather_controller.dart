import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherController extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  List<WeatherModel> villes = [];
  double progression = 0.0;
  bool estTermine = false;
  String? erreur;

  Future<void> demarrer() async {
    villes = [];
    progression = 0.0;
    estTermine = false;
    erreur = null;
    notifyListeners();

    final step = 1.0 / ApiConfig.villes.length;

    for (final nom in ApiConfig.villes) {
      try {
        final result = await _service.getMeteoVille(nom);
        villes = [...villes, result];
        progression = (progression + step).clamp(0.0, 1.0);
        erreur = null;
      } catch (e) {
        erreur = 'Impossible de récupérer la météo. Vérifie ta connexion.';
        notifyListeners();
        return;
      }
      notifyListeners();
    }

    estTermine = true;
    notifyListeners();
  }

  void recommencer() {
    demarrer();
  }

  void retenter() {
    demarrer();
  }
}
