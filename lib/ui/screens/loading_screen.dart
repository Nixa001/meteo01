import 'package:examen_flutter/controllers/weather_controller.dart';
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
  final WeatherController _controller = WeatherController();
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onUpdate);
    _controller.demarrer();
  }

  void _onUpdate() {
    if (!mounted) return;

    if (_controller.estTermine && !_navigated) {
      _navigated = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) =>
                WeatherMainScreen(villes: _controller.villes),
          ),
          (route) => false,
        );
      });
    }

    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onUpdate);
    _controller.dispose();
    super.dispose();
  }

  String get _message {
    if (_controller.progression > 0.8) {
      return "Plus que quelques secondes avant d'avoir le résultat…";
    } else if (_controller.progression > 0.4) {
      return "C'est presque fini…";
    }
    return "Nous téléchargeons les données…";
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_controller.erreur != null) {
      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off_rounded, size: 60, color: Colors.redAccent),
                const SizedBox(height: 20),
                Text(
                  _controller.erreur!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(fontSize: 16),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    _navigated = false;
                    _controller.retenter();
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(
                    "Retenter",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentBlue,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LinearPercentIndicator(
                animation: true,
                animateFromLastPercent: true,
                lineHeight: 12.0,
                percent: _controller.progression,
                barRadius: const Radius.circular(10),
                progressColor: AppColors.accentBlue,
                backgroundColor: Colors.white10,
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 30),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Text(
                  _message,
                  key: ValueKey(_message),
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
