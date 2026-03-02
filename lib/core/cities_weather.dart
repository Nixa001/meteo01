import 'package:flutter/material.dart';

List<Map<String, dynamic>> citiesWeather = [
  {
    'city': 'Dakar',
    'temp': '28°',
    'lat': 14.6937, 'lng': -17.4441,
    'desc': 'Ensoleillé', 'icon': Icons.wb_sunny
  },
  {
    'city': 'Paris',
    'temp': '12°',
    'lat': 48.8566, 'lng': 2.3522,
    'desc': 'Pluvieux', 'icon': Icons.umbrella
  },
  {
    'city': 'New York',
    'temp': '18°',
    'lat': 40.7128, 'lng': -74.0060, // USA
    'desc': 'Nuageux', 'icon': Icons.cloud
  },
  {
    'city': 'Tokyo',
    'temp': '22°',
    'lat': 35.6895, 'lng': 139.6917, // Japon
    'desc': 'Orageux', 'icon': Icons.thunderstorm
  },
  {
    'city': 'Montreal',
    'temp': '-5°',
    'lat': 45.5017, 'lng': -73.5673, // Canada
    'desc': 'Neige', 'icon': Icons.ac_unit
  },
];