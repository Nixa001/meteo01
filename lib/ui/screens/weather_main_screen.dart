import 'package:examen_flutter/main.dart';
import 'package:examen_flutter/ui/screens/home_screen.dart';
import 'package:examen_flutter/ui/screens/loading_screen.dart';
import 'package:examen_flutter/ui/widgets/theme_toggle.dart';
import 'package:examen_flutter/ui/widgets/weather_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class WeatherMainScreen extends StatelessWidget {
  const WeatherMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Données manuelles (Mocking) pour le design
    final List<Map<String, dynamic>> citiesWeather = [
      {'city': 'Dakar', 'temp': '28°', 'desc': 'Ensoleillé', 'icon': Icons.wb_sunny},
      {'city': 'Paris', 'temp': '12°', 'desc': 'Pluvieux', 'icon': Icons.umbrella},
      {'city': 'New York', 'temp': '18°', 'desc': 'Nuageux', 'icon': Icons.cloud},
      {'city': 'Tokyo', 'temp': '22°', 'desc': 'Orageux', 'icon': Icons.thunderstorm},
      {'city': 'Montreal', 'temp': '-5°', 'desc': 'Neige', 'icon': Icons.ac_unit},
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: ThemeToggle(
              isDark: isDark,
              onToggle: () => MyApp.themeManager.toggleTheme(),
            ),
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.accentBlue),
          onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen()
            ),
            (route) => true
          );
        },
      ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                "Résultats Météo",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: citiesWeather.length,
                itemBuilder: (context, index) {
                  final data = citiesWeather[index];
                  return WeatherCard(data: data);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoadingScreen()
                      ),
                      (route) => true
                    );
                  },
                  icon: const Icon(Icons.refresh_rounded, color: AppColors.accentBlue),
                  label: Text(
                    "Recommencer",
                    style: GoogleFonts.poppins(color: AppColors.accentBlue, fontWeight: FontWeight.w600),
                  ),
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    backgroundColor: AppColors.accentBlue.withOpacity(0.1),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}