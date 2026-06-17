import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'MaintenanceScreen.dart';
import 'UpdateApkScreen.dart';
import 'AvisClientsScreen.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Pour stocker le token JWT
class AdminHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Espace Administrateur')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          ListTile(
            leading: Icon(Icons.rate_review),
            title: Text('Tous les avis clients'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AvisClientsScreen())),
          ),
          ListTile(
            leading: Icon(Icons.update),
            title: Text('Gestion des mises à jour de l\'APK'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => UpdateApkScreen())),
          ),
          ListTile(
            leading: Icon(Icons.build),
            title: Text('Maintenance de l\'application'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MaintenanceScreen())),
          ),
          // Ajoute d’autres modules...
        ],
      ),
    );
  }
}
