import 'package:flutter/material.dart';
import 'screens/Splash_Screen.dart';

Map<int, Color> bordeauxSwatch = {
  50: Color(0xFFF2E5E7),
  100: Color(0xFFDBBFC3),
  200: Color(0xFFC2999D),
  300: Color(0xFFA67377),
  400: Color(0xFF8F4F53),
  500: Color(0xFF800020), // Couleur principale bordeaux
  600: Color(0xFF73001C),
  700: Color(0xFF660018),
  800: Color(0xFF590014),
  900: Color(0xFF3D000C),
};

final MaterialColor bordeaux = MaterialColor(0xFF800020, bordeauxSwatch);


void main() {
  runApp(BestWesternApp());
}

class BestWesternApp extends StatelessWidget {
  const BestWesternApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Best Western PLUS Soaho Douala',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF3D000C),  // Utilisation de la couleur bordeaux personnalisée
        fontFamily: 'Roboto',
      ),
      home: SplashScreen(),
      routes: {
        '/home': (context) => SplashScreen(),
      },
    );
  }
}
