import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'mealsscreen.dart';

// Modèle Chambre (inchangé)
class Chambre {
  final String nom;
  final String image;
  final String capacite;
  final String lit;
  final String wifi;
  final String climatisation;
  final String minibar;
  final String prixParNuit;
  final String description;

  Chambre({
    required this.nom,
    required this.image,
    required this.capacite,
    required this.lit,
    required this.wifi,
    required this.climatisation,
    required this.minibar,
    required this.prixParNuit,
    required this.description,
  });
}

class RoomDetailsScreen extends StatelessWidget {
  final Chambre chambre;

  const RoomDetailsScreen({Key? key, required this.chambre}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(chambre.nom, style: TextStyle(fontFamily: 'cascadiamonobold')),
        backgroundColor: Color(0xFF3D000C),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image plein écran (AJOUTÉ)

            SizedBox(height: 24),
            // Titre + Prix
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    chambre.nom,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3D000C),
                      fontFamily: 'cascadiamonobold',
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Color(0xFF3D000C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${chambre.prixParNuit}/nuit',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Description
            Text(
              chambre.description,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 24),
            // Détails spécifiques
            ExpansionTile(
              title: Text('Détails complets', style: TextStyle(fontWeight: FontWeight.bold)),
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoRow('Capacité', chambre.capacite),
                      _buildInfoRow('Lit', chambre.lit),
                      _buildInfoRow('WiFi', chambre.wifi),
                      _buildInfoRow('Climatisation', chambre.climatisation),
                      _buildInfoRow('Mini-bar', chambre.minibar),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String titre, String info) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$titre : ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Expanded(child: Text(info, style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}

class RoomsScreen extends StatelessWidget {
  final List<Chambre> chambres = [
    Chambre(
      nom: 'Standard',
      image: 'assets/standard.jpg',
      capacite: '2 personnes',
      lit: '1 lit Queen Size (40m²)',
      wifi: 'Gratuit - 50 Mbps',
      climatisation: 'Individuelle',
      minibar: 'Basique (eau, soda)',
      prixParNuit: '95 000 FCFA',
      description: 'Chambre confortable pour voyageurs d\'affaires. Équipements essentiels avec un excellent rapport qualité-prix.',
    ),
    Chambre(
      nom: 'Loft',
      image: 'assets/loft.jpg',
      capacite: '2 personnes',
      lit: '1 lit King Size (45m²)',
      wifi: 'Gratuit - 100 Mbps',
      climatisation: 'Individuelle + plafond',
      minibar: 'Complet (alcools premium)',
      prixParNuit: '145 000 FCFA',
      description: 'Espace moderne avec un salon. Parfait pour les séjours prolongés.',
    ),
    Chambre(
      nom: 'Business',
      image: 'assets/bussiness.jpg',
      capacite: '2-3 personnes',
      lit: '1 lit King Size + bureau (75m²)',
      wifi: 'Gratuit - 200 Mbps fibre',
      climatisation: 'Individuelle',
      minibar: 'Premium + Nespresso',
      prixParNuit: '245 000 FCFA',
      description: 'Conçue pour les professionnels : bureau spacieux, éclairage task-oriented et connectivité optimale.',
    ),
    Chambre(
      nom: 'Premium',
      image: 'assets/premium.jpg',
      capacite: '2-4 personnes',
      lit: '1 lit King + 1 lit simple (95m²)',
      wifi: 'Gratuit - 300 Mbps + Ethernet',
      climatisation: 'Individuelle multi-zones',
      minibar: 'Luxe (Champagne, caviar)',
      prixParNuit: '345 000 FCFA',
      description: 'Suite luxueuse avec balcon privé et services exclusifs 24/7.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Slogan
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Text(
                "Découvrez nos chambres irrésistibles au Best Western Soaho ! Du confort au luxe ultime",
                style: TextStyle(
                  fontSize: 25,
                  color: Color(0xFF3D000C),
                  fontWeight: FontWeight.bold,
                  fontFamily: 'cascadiamonobold',
                ),
                textAlign: TextAlign.center,
              ),
            ),
            // ✅ CAROUSEL AUTOMATIQUE CHAMBRES
            SizedBox(
              height: 220,
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,                    // ✅ Défilement automatique
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.easeInOut,
                  viewportFraction: 0.85,            // Montre les côtés
                  enlargeCenterPage: true,           // Agrandit centrale
                  scrollDirection: Axis.horizontal,
                  padEnds: true,
                ),
                items: chambres.map((chambreItem) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RoomDetailsScreen(chambre: chambreItem),
                        ),
                      );
                    },
                    child: SizedBox(
                      width: 260,
                      height: 220,
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.asset(
                                chambreItem.image,
                                width: 260,
                                height: 160,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                chambreItem.nom,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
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
                    ),
                  );
                }).toList(),
              ),
            ),
            // Bouton Suivant
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (context) => MealsScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                ),
                child: Text(
                  "Suivant",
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
