import 'package:examen_flutter/core/app_colors.dart';
import 'package:examen_flutter/ui/screens/city_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const WeatherCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
         Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => CityDetailScreen(cityData: data)
          ),
          (route) => true
    );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['city'], style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                Text(data['desc'], style: GoogleFonts.poppins(color: AppColors.textSecondary)),
              ],
            ),
            Row(
              children: [
                Text(data['temp'], style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(width: 10),
                Icon(data['icon'], color: AppColors.accentBlue, size: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}