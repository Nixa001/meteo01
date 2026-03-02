import 'dart:async';
import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../services/weather_service.dart';

// ChangeNotifier permet de notifier les widgets quand les donnees changent
class WeatherController extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  // State de l'app
  List<WeatherModel> villes = [];  
  double progression = 0.0;        
  bool estTermine = false;       
  String? erreur;        

  Timer? _timer;

  // Appele par murrill pour start l'app
  void demarrer() {
    villes = [];
    progression = 0.0;
    estTermine = false;
    erreur = null;
    notifyListeners();

    // Appel API immediat pui chaque 3 secondes
    _appelApi();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => _appelApi());
  }

  Future<void> _appelApi() async {
    try {
      final resultats = await _service.getMeteoToutesVilles();
      villes = resultats;

      // Avancer la progression de 20% à chaque appel (5 appels = 100%)
      progression = (progression + 0.2).clamp(0.0, 1.0);

      if (progression >= 1.0) {
        estTermine = true;
        _timer?.cancel();
      }

      erreur = null;
    } catch (e) {
      erreur = 'Impossible de recuperer la meteo. Verifie ta connexion.';
    }

    notifyListeners(); 
  }

  // Appele par le bouton "Recommencer"
  void recommencer() {
    _timer?.cancel();
    demarrer();
  }

  // Appele par le bouton "Retenter" en cas d'erreur
  void retenter() {
    erreur = null;
    notifyListeners();
    _appelApi();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
