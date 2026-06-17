import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'login_screen.dart';

class MealsScreen extends StatelessWidget {
  final List<Map<String, String>> repas = [
    {'image': 'assets/repas1.jpg', 'nom': 'Petit-déjeuner'},
    {'image': 'assets/repas2.jpg', 'nom': 'Déjeuner'},
    {'image': 'assets/repas3.jpg', 'nom': 'Dessert'},
    {'image': 'assets/repas4.jpg', 'nom': 'Buffet Soir'},
    {'image': 'assets/repas.jpg', 'nom': 'Spécialités'},
    {'image': 'assets/repas5.jpg', 'nom': 'Buffet Gourmet'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Slogan en haut
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
              child: Text(
                "Des saveurs d'exception au Best Western Soaho qui n'attendent que vous !",
                style: TextStyle(
                  fontSize: 25,
                  color: Color(0xFF3D000C),
                  fontWeight: FontWeight.bold,
                  fontFamily: 'cascadiamonobold',
                ),
                textAlign: TextAlign.center,
              ),
            ),
            // ✅ CAROUSEL AUTOMATIQUE
            SizedBox(
              height: 220,
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,                    // ✅ Défilement automatique
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.easeInOut,
                  viewportFraction: 0.85,            // ✅ Montre un peu des côtés
                  enlargeCenterPage: true,           // ✅ Agrandit la carte centrale
                  scrollDirection: Axis.horizontal,
                  padEnds: true,
                ),
                items: repas.map((repasItem) {
                  return SizedBox(
                    width: 200,
                    height: 220,
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.asset(
                              repasItem['image']!,
                              width: 200,
                              height: 160,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 8),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              repasItem['nom']!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF3D000C),
                                fontFamily: 'cascadiamonobold',
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            // Bouton en bas
            Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                ),
                child: Text(
                  "Se connecter",
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF3D000C),
                    fontWeight: FontWeight.bold,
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
