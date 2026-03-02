import 'package:flutter/material.dart';

import '../models/weather_model.dart';

class WeatherTable extends StatelessWidget {
  final List<WeatherModel> villes;

  // Callback appele quand l'utilisateur clique sur une ville
  final void Function(WeatherModel ville) onVilleSelectionnee;

  const WeatherTable({
    super.key,
    required this.villes,
    required this.onVilleSelectionnee,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Ville')),
          DataColumn(label: Text('Temp (°C)')),
          DataColumn(label: Text('Humidite (%)')),
          DataColumn(label: Text('Vent (m/s)')),
          DataColumn(label: Text('Ciel')),
        ],
        rows: villes.map((meteo) {
          return DataRow(
            // Clic sur une ligne → on ouvre la page detail
            onSelectChanged: (_) => onVilleSelectionnee(meteo),
            cells: [
              DataCell(Text(meteo.ville)),
              DataCell(Text('${meteo.temperature}')),
              DataCell(Text('${meteo.humidite}')),
              DataCell(Text('${meteo.vitesseVent}')),
              DataCell(Text(meteo.description)),
            ],
          );
        }).toList(),
      ),
    );
  }
}
