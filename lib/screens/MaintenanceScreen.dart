import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart'; // Pour stocker le token JWT
import 'AdminHomeScreen.dart';
class MaintenanceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Tu peux afficher des infos dynamiques depuis une API admin (logs, erreurs)
    return Scaffold(
      appBar: AppBar(title: Text('Maintenance')),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: Column(
          children: [
            Text('Diagnostic & Maintenance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 20),
            Text('Vous pouvez :'),
            ListTile(
              leading: Icon(Icons.report),
              title: Text('Consulter les derniers logs'),
            ),
            ListTile(
              leading: Icon(Icons.backup),
              title: Text('Vérifier la sauvegarde des données'),
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Voir les erreurs récentes de l\'APK'),
            ),
            // Ajoute des Widgets pour récupérer dynamiquement les informations depuis l’API admin
          ],
        ),
      ),
    );
  }
}
