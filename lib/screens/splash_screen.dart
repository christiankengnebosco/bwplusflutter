// splash_screen.dart
import 'package:flutter/material.dart';

import 'HotelWelcomeScreen.dart';
// ton écran de connexion

class SplashScreen extends StatefulWidget {


  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );
    _anim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();

    // Après 3 secondes, on passe à l'authentification
    Future.delayed(Duration(seconds: 5), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => HotelWelcomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _anim,
        child: Container(
          color: Colors.white,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/logobest.png', height: 120),
                SizedBox(height: 24),
                Text(
                  "Wherever Life Takes You, Best Western is There",    // Ton slogan ici
                  style: TextStyle(
                      fontSize: 15, fontFamily: 'cascadiamonobold', fontStyle: FontStyle.italic, color: Color(0xFF3D000C), fontWeight: FontWeight.bold,),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
