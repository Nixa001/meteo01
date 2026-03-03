class WeatherModel {
  final String ville;
  final double temperature;
  final String description;
  final int humidite;
  final double vitesseVent;
  final double latitude;
  final double longitude;

  WeatherModel({
    required this.ville,
    required this.temperature,
    required this.description,
    required this.humidite,
    required this.vitesseVent,
    required this.latitude,
    required this.longitude,
  });

  //transforme le JSON recu de l'API en objet WeatherModel
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      ville:        json['name'],
      temperature:  (json['main']['temp'] as num).toDouble(),
      description:  json['weather'][0]['description'],
      humidite:     json['main']['humidity'],
      vitesseVent:  (json['wind']['speed'] as num).toDouble(),
      latitude:     (json['coord']['lat'] as num).toDouble(),
      longitude:    (json['coord']['lon'] as num).toDouble(),
    );
  }
}
