import 'dart:async';
import 'package:examen_flutter/ui/screens/weather_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import '../../core/app_colors.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double progress = 0.0;
  String currentMessage = "Nous téléchargeons les données…";

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  void _simulateLoading() {
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!mounted) return;

      setState(() {
        if (progress < 1.0) {
          progress = (progress + 0.005).clamp(0.0, 1.0); 

          if (progress > 0.8) {
            currentMessage = "Plus que quelques secondes avant d’avoir le résultat…";
          } else if (progress > 0.4) {
            currentMessage = "C’est presque fini…";
          }
        } else {
          timer.cancel();
          _navigateToResult();
        }
      });
    });
  }

  void _navigateToResult() {
     Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => WeatherMainScreen()
      ),
      (route) => true
    );
  }

  @override
  Widget build(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, 
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LinearPercentIndicator(
                animation: false, 
                lineHeight: 12.0,
                percent: progress,
                barRadius: const Radius.circular(10),
                progressColor: AppColors.accentBlue,
                backgroundColor: Colors.white10,
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 30),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Text(
                  currentMessage,
                  key: ValueKey(currentMessage),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: isDark ? Colors.white : Colors.black87,
                    fontSize: 16,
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