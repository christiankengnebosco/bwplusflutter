import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';

class AvisClientsScreen extends StatefulWidget {
  @override
  State<AvisClientsScreen> createState() => _AvisClientsScreenState();
}

class _AvisClientsScreenState extends State<AvisClientsScreen> {
  List avis = [];
  bool isLoading = true;

  // ← NOUVELLE FONCTION PARTAGER
  void _partagerAvis(Map<String, dynamic> avisItem) {
    final String textePartage = '''
⭐ AVIS CLIENT HOTEL ⭐

👤 Client: ${avisItem['nom_client']} 
🛏️ Chambre: ${avisItem['numero_chambre']}
⭐ Note: ${avisItem['note']}/5
📅 Date: ${avisItem['date_avis'] ?? 'Non disponible'}

💬 Commentaire: 
${avisItem['commentaire']}

${avisItem['reponse_client'] != null && avisItem['reponse_client'] != ''
        ? '✅ Réponse Hôtel: ${avisItem['reponse_client']}'
        : '⏳ En attente de réponse'}

#HotelManagement #AvisClient #${avisItem['nom_client']}
    ''';

    Share.share(textePartage);
  }

  // ← NOUVELLE FONCTION FORMAT DATE
  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'Date non disponible';

    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} à ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateString; // Retourne la date brute si parsing échoue
    }
  }

  Future<void> fetchAvis() async {
    try {
      setState(() { isLoading = true; });

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('admin_token');

      final response = await http.get(
        Uri.parse('http://192.168.1.42:3000/api/admin/avis'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          avis = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() { isLoading = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur serveur: ${response.statusCode}')),
        );
      }
    } catch (e) {
      setState(() { isLoading = false; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur connexion: $e')),
      );
    }
  }

  Future<void> _ouvrirDialogReponse(Map<String, dynamic> avisItem) async {
    final TextEditingController _reponseController = TextEditingController(
      text: avisItem['reponse_client'] ?? '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Répondre à ${avisItem['nom_client']}'),
          content: TextField(
            controller: _reponseController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Entrez votre réponse ici',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  final prefs = await SharedPreferences.getInstance();
                  final token = prefs.getString('admin_token');

                  final response = await http.post(
                    Uri.parse(
                        'http://192.168.1.42:3000/api/admin/avis/${avisItem['id']}/reponse'),
                    headers: {
                      'Content-Type': 'application/json',
                      'Authorization': 'Bearer $token',
                    },
                    body: jsonEncode({
                      'reponse': _reponseController.text,
                    }),
                  );

                  if (response.statusCode == 200) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Réponse envoyée au client.')),
                    );
                    Navigator.pop(context);
                    fetchAvis();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              'Erreur lors de l\'envoi de la réponse: ${response.statusCode}')),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erreur connexion: $e')),
                  );
                }
              },
              child: Text('Envoyer'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    fetchAvis();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Avis des Clients'),
        backgroundColor: Color(0xFF3D000C),
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : avis.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.reviews, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun avis pour le moment',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      )
          : ListView.builder(
        itemCount: avis.length,
        itemBuilder: (context, i) {
          final item = avis[i];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 7, horizontal: 15),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              title: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.blue[100],
                    child: Text(
                      item['nom_client']?[0].toUpperCase() ?? 'C',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3D000C),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nom_client'] ?? 'Client anonyme',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        // ← AFFICHAGE DATE/HEURE
                        Padding(
                          padding: EdgeInsets.only(top: 4),
                          child: Text(
                            _formatDate(item['date_avis']),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: EdgeInsets.only(top: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chambre ${item['numero_chambre']} • ★ ${item['note']}/5',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item['commentaire'] ?? "",
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 8),
                    if (item['reponse_client'] != null &&
                        item['reponse_client'] != '')
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green[200]!),
                        ),
                        child: Text(
                          '✅ Réponse: ${item['reponse_client']}',
                          style: TextStyle(
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                            color: Colors.green[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.share, color: Colors.orange),
                    tooltip: 'Partager cet avis',
                    onPressed: () => _partagerAvis(item),
                  ),
                  IconButton(
                    icon: Icon(Icons.reply, color: Colors.blue),
                    tooltip: 'Répondre',
                    onPressed: () => _ouvrirDialogReponse(item),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    tooltip: 'Supprimer',
                    onPressed: () async {
                      try {
                        final prefs =
                        await SharedPreferences.getInstance();
                        final token = prefs.getString('admin_token');

                        await http.delete(
                          Uri.parse(
                              'http://192.168.1.42:3000/api/admin/avis/${item['id']}'),
                          headers: {
                            'Authorization': 'Bearer $token',
                          },
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Avis supprimé')),
                        );
                        fetchAvis();
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                              Text('Erreur suppression: $e')),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
