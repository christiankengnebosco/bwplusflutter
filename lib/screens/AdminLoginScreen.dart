import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'AdminHomeScreen.dart';

class AdminLoginScreen extends StatefulWidget {
  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _username = '';
  String _password = '';
  bool _isLoading = false;
  bool _showPassword = false; // Ajouté : contrôle œil

  Future<void> _submitAdmin() async {
    if (_formKey.currentState!.validate()) {
      setState(() { _isLoading = true; });

      try {
        final response = await http.post(
          Uri.parse('http://192.168.1.42:3000/api/auth/admin'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'username': _username, 'password': _password}),
        );
        final data = jsonDecode(response.body);

        setState(() { _isLoading = false; });

        if (response.statusCode == 200 && data['admin'] == true) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('admin_token', data['token']);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => AdminHomeScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data['message'] ?? 'Identifiants invalides')),
          );
        }
      } catch (e) {
        setState(() { _isLoading = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur connexion serveur')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Connexion Admin", style: TextStyle(color: Colors.white))),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(18.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // IMAGE Best Western (adapter l’URL à ton asset local ou distant)
                    Image.asset('assets/best3.jpeg', height: 90),
                    SizedBox(height: 16),
                    Text(
                      'Connexion ADMIN',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF3D000C),
                      ),
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Nom d\'utilisateur'),
                      validator: (val) => val == null || val.isEmpty ? 'Entrer le nom' : null,
                      onChanged: (val) => _username = val,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        suffixIcon: IconButton(
                          icon: Icon(
                            _showPassword ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _showPassword = !_showPassword;
                            });
                          },
                        ),
                      ),
                      obscureText: !_showPassword,
                      validator: (val) => val == null || val.isEmpty ? 'Entrer le mot de passe' : null,
                      onChanged: (val) => _password = val,
                    ),
                    SizedBox(height: 20),
                    _isLoading
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF3D000C)),
                      onPressed: _submitAdmin,
                      child: Text('Se connecter', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
