import 'package:examen_flutter/core/app_colors.dart';
import 'package:examen_flutter/models/weather_model.dart';
import 'package:examen_flutter/ui/screens/city_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel model;

  const WeatherCard({super.key, required this.model});

  IconData _getIcon(String description) {
    final d = description.toLowerCase();
    if (d.contains('soleil') || d.contains('dégagé') || d.contains('ensoleillé') || d.contains('clair')) {
      return Icons.wb_sunny;
    } else if (d.contains('orage') || d.contains('tonnerre')) {
      return Icons.thunderstorm;
    } else if (d.contains('pluie') || d.contains('averse') || d.contains('bruine') || d.contains('pluv')) {
      return Icons.umbrella;
    } else if (d.contains('neige') || d.contains('grêle') || d.contains('verglas')) {
      return Icons.ac_unit;
    } else if (d.contains('brouillard') || d.contains('brume') || d.contains('fumée')) {
      return Icons.foggy;
    }
    return Icons.cloud;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CityDetailScreen(model: model),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.ville,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  model.description,
                  style: GoogleFonts.poppins(color: AppColors.textSecondary),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  '${model.temperature.round()}°C',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(_getIcon(model.description), color: AppColors.accentBlue, size: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
