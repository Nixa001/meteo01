import 'package:examen_flutter/core/app_colors.dart';
import 'package:examen_flutter/main.dart';
import 'package:examen_flutter/ui/screens/loading_screen.dart';
import 'package:examen_flutter/ui/widgets/theme_toggle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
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
        leading: const SizedBox(),
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Center(
                child: Icon(
                    Icons.cloud, 
                    size: 250,
                    color: isDark ? AppColors.accentBlue : Colors.blueAccent,
                ),
              ),

              Column(
                children: [
                  Text(
                    "Explorez la météo comme jamais auparavant",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Vivez une expérience météo immersive avec des données précises et un design élégant.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: isDark ? AppColors.textSecondary : Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoadingScreen()
                      ),
                      (route) => true
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: isDark ? 0 : 10,
                    shadowColor: AppColors.accentBlue.withOpacity(0.4),
                  ),
                  child: Text(
                    "Commencer",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}