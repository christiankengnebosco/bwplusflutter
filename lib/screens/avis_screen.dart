import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'dart:convert';
class AvisScreen extends StatefulWidget {


  @override
  State<AvisScreen> createState() => _AvisScreenState();
}

class _AvisScreenState extends State<AvisScreen> {
  int _rating = 0;
  String _comment = '';
  String _userName = '';
  String _userEmail = '';
  String _chambre = '';
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, dynamic>> _avisList = [];

  void _submitAvis() async {
    if (_formKey.currentState!.validate() && _rating > 0) {
      // Requête POST vers ton API Node.js, route /api/avis
      final response = await http.post(
        Uri.parse('http://192.168.1.42:3000/api/avis'), // Mets ici l'IP du serveur Node.js
        headers: {
          'Content-Type': 'application/json',
          // 'Authorization': token ?? '', // décommente si tu protèges avec JWT
        },
        body: jsonEncode({
          'note': _rating,
          'commentaire': _comment,
          'nom_client': _userName,
          'email_client': _userEmail,
          'numero_chambre': _chambre,
        }),
      );

      if (response.statusCode == 200) {
        setState(() {
          _avisList.insert(0, {
            'rating': _rating,
            'comment': _comment,
            'date': DateTime.now(),
            'userProfile': {
              'name': _userName,
              'email': _userEmail,
              'numero': _chambre,
            },
          });
          _rating = 0;
          _comment = '';
          _userName = '';
          _userEmail = '';
          _chambre = '';
        });
        _formKey.currentState!.reset();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Merci pour votre avis !')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur serveur : ${response.statusCode}')),
        );
      }
    } else if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez donner une note.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'Partagez votre expérience',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: [
                // Nouveau champ Nom utilisateur
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Votre nom',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) =>
                  val == null || val.isEmpty ? 'Veuillez entrer votre nom' : null,
                  onChanged: (val) => _userName = val,
                ),
                SizedBox(height: 12),
                // Nouveau champ Numero de chambre
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Votre Numero de chambre',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) =>
                  val == null || val.isEmpty ? 'Veuillez entrer votre Numero de chambre' : null,
                  onChanged: (val) => _chambre = val,
                ),
                SizedBox(height: 12),
                // Nouveau champ Email utilisateur
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Votre email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) => val == null || !val.contains('@')
                      ? 'Email invalide'
                      : null,
                  onChanged: (val) => _userEmail = val,
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                        (index) => IconButton(
                      icon: Icon(
                        Icons.star,
                        color: _rating > index ? Colors.amber : Colors.grey[400],
                        size: 32,
                      ),
                      onPressed: () => setState(() => _rating = index + 1),
                    ),
                  ),
                ),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Votre commentaire',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (val) => val == null || val.isEmpty
                      ? 'Veuillez écrire un commentaire'
                      : null,
                  onChanged: (val) => _comment = val,
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _submitAvis,
                  child: Text('Envoyer'),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Divider(),
          Expanded(
            child: _avisList.isEmpty
                ? Center(child: Text('Aucun avis pour le moment.'))
                : ListView.builder(
              itemCount: _avisList.length,
              itemBuilder: (context, index) {
                final avis = _avisList[index];
                final user = avis['userProfile'] ?? {};
                return ListTile(
                  leading: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      5,
                          (i) => Icon(
                        Icons.star,
                        color: avis['rating'] > i
                            ? Colors.amber
                            : Colors.grey[300],
                        size: 18,
                      ),
                    ),
                  ),
                  title: Text(avis['comment']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Par: ${user['name'] ?? "Anonyme"} - ${user['email'] ?? ""} de la chambre N° ${user['numero'] ?? ""}',
                        style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                      ),
                      Text(
                        '${avis['date'].day}/${avis['date'].month}/${avis['date'].year} à '
                            '${avis['date'].hour}h${avis['date'].minute.toString().padLeft(2, '0')}',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.share),
                    onPressed: () {
                      final message =
                          'Avis utilisateur\nNote : ${avis['rating']}/5\n'
                          'Commentaire : ${avis['comment']}\n'
                          'Par : ${user['name'] ?? "Anonyme"} - ${user['email'] ?? ""} de la chambre N° ${user['numero'] ?? ""}';
                      Share.share(message);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
