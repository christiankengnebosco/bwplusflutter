import 'package:flutter/material.dart';
import 'RoomsScreen.dart';

class HotelWelcomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.asset(
              'assets/hotel4.jpg',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
            child: Column(
              children: [
                Text(
                  "Bienvenue à l'Hôtel Best Western PLUS Soaho Douala Airport ",
                  style: TextStyle(
                    fontSize: 25,
                    color: Color(0xFF3D000C),
                    fontFamily: 'cascadiamonobold',
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 36),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => RoomsScreen())),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                  ),
                  child: Text(
                    "Suivant",
                    style: TextStyle(fontSize: 18, color: Color(0xFF3D000C), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
