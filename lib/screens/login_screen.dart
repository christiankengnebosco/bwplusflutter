import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'AdminHomeScreen.dart'; // à créer, la home admin
import 'AdminLoginScreen.dart'; // à créer, la page login admin
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _code = '';
  bool _acceptTerms = false;
  bool _isLoading = false;

  Future<void> _submit() async {
    if (_formKey.currentState!.validate() && _acceptTerms) {
      setState(() { _isLoading = true; });
      try {
        final url = 'http://192.168.1.42:3000/api/auth/wifi';
        print('--- Début de la requête HTTP POST ---');
        print('URL: $url');
        print('Body envoyé: ${jsonEncode({'code': _code})}');
        final response = await http.post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'code': _code}),
        );
        print('HTTP RESPONSE STATUS: ${response.statusCode}');
        print('HTTP RESPONSE BODY: ${response.body}');

        final data = jsonDecode(response.body);

        setState(() { _isLoading = false; });

        if (response.statusCode == 200 && data['valid'] == true) {
          print('Connexion réussie, token: ${data['token']}');
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('jwt_token', data['token']);

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        } else {
          print('Échec login, code ${response.statusCode}, message: ${data['message']}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data['message'] ?? 'Code invalide')),
          );
        }
      } catch (err) {
        setState(() { _isLoading = false; });
        print('EXCEPTION pendant HTTP POST : $err');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur de connexion au serveur')),
        );
      }
    } else if (!_acceptTerms) {
      print('Tentative sans accepter les termes et conditions');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez accepter les Termes et conditions')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/best2.jpeg', fit: BoxFit.cover),
          Container(color: Colors.white.withOpacity(0.85)),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('BIENVENUE AU', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19, color: Color(0xFF3D000C))),
                          SizedBox(height: 10),
                          Image.asset('assets/best3.jpeg', height: 65),
                          SizedBox(height: 12),
                          Text('NOUS ESPERONS QUE VOUS AIMEZ VOTRE SEJOUR.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14)),
                          SizedBox(height: 10),
                          Text('CONNECTEZ-VOUS AVEC UN\nCODE D\'ACCÈS / CONFÉRENCE', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5, color: Color(0xFF3D000C))),
                          SizedBox(height: 4),
                          Text('Pour obtenir un code, contactez la Réception', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                          SizedBox(height: 20),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text('CODE D\'ACCÈS / CONFÉRENCE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Colors.blueGrey[800])),
                          ),
                          SizedBox(height: 6),
                          TextFormField(
                            decoration: InputDecoration(
                              hintText: 'Entrez votre code ici',
                              border: UnderlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                            ),
                            validator: (value) => value == null || value.isEmpty ? 'Entrez votre code' : null,
                            onChanged: (val) => setState(() => _code = val),
                          ),
                          SizedBox(height: 18),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: _acceptTerms,
                                onChanged: (val) => setState(() => _acceptTerms = val!),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _acceptTerms = !_acceptTerms),
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'En cliquant sur Continuer, vous acceptez les ',
                                      style: TextStyle(fontSize: 12, color: Colors.black87),
                                      children: [
                                        TextSpan(
                                          text: 'Termes et conditions',
                                          style: TextStyle(
                                            color: Color(0xFF3D000C),
                                            decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF3D000C),
                                padding: EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: _isLoading ? null : _submit,
                              child: _isLoading
                                  ? CircularProgressIndicator(color: Colors.white)
                                  : Text('CONTINUER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                            ),
                          ),
                          SizedBox(height: 12),
                          // **Bouton accès administrateur**
                          TextButton(
                            onPressed: () {
                              Navigator.push(context,
                                MaterialPageRoute(builder: (context) => AdminLoginScreen()),
                              );
                            },
                            child: Text("Accès Administrateur", style: TextStyle(color: Color(0xFF3D000C))),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
