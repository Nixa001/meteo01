import 'package:examen_flutter/main.dart';
import 'package:examen_flutter/models/weather_model.dart';
import 'package:examen_flutter/ui/screens/home_screen.dart';
import 'package:examen_flutter/ui/screens/loading_screen.dart';
import 'package:examen_flutter/ui/widgets/theme_toggle.dart';
import 'package:examen_flutter/ui/widgets/weather_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class WeatherMainScreen extends StatelessWidget {
  final List<WeatherModel> villes;

  const WeatherMainScreen({super.key, required this.villes});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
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
              MaterialPageRoute(builder: (context) => const HomeScreen()),
              (route) => false,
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
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: villes.length,
                itemBuilder: (context, index) {
                  return WeatherCard(model: villes[index]);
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
                        builder: (context) => const LoadingScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.refresh_rounded, color: AppColors.accentBlue),
                  label: Text(
                    "Recommencer",
                    style: GoogleFonts.poppins(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: AppColors.accentBlue.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
