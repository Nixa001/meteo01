import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class CityDetailScreen extends StatelessWidget {
  final Map<String, dynamic> cityData;

  const CityDetailScreen({super.key, required this.cityData});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final double lat = cityData['lat'] ?? 14.6937; // Valeur par défaut si null
    final double lng = cityData['lng'] ?? -17.4441;
    final LatLng cityLocation = LatLng(lat, lng); 

    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: isDark ? Colors.white : Colors.black),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: cityLocation,
              zoom: 12,
            ),
            markers: {
              Marker(
                markerId: MarkerId(cityData['city']),
                position: cityLocation,
                infoWindow: InfoWindow(title: cityData['city']),
              ),
            },
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapType: isDark ? MapType.hybrid : MapType.normal,
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 300,
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: isDark ? Colors.black.withOpacity(0.8) : Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    cityData['city'],
                    style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${cityData['temp']}",
                    style: GoogleFonts.poppins(fontSize: 48, fontWeight: FontWeight.w300),
                  ),
                  Text(
                    cityData['desc'],
                    style: GoogleFonts.poppins(color: AppColors.textSecondary, fontSize: 18),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      buildMiniStat("Vent", "12 km/h"),
                      buildMiniStat("Humidité", "78%"),
                      buildMiniStat("Indice UV", "Faible"),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMiniStat(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}