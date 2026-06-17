import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart'; // Pour stocker le token JWT
import 'AdminHomeScreen.dart';

class UpdateApkScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Exemple statique, à connecter à ton API selon tes besoins
    String lastVersion = "1.2.5";
    String downloadUrl = "https://tonsite.com/apk/latest.apk";

    return Scaffold(
      appBar: AppBar(title: Text("Mise à jour APK")),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version actuelle disponible :', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('v$lastVersion', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.download),
              onPressed: () {
                // Ouvre le lien de téléchargement
                // Utilise url_launcher ou webview si tu veux gérer autrement
              },
              label: Text('Télécharger APK'),
            ),
            SizedBox(height: 30),
            Text('Téléversement de nouvelle version : (à faire via back-office ou lien API)'),
          ],
        ),
      ),
    );
  }
}
