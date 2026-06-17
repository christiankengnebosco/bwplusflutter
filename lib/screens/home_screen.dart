import 'package:flutter/material.dart';
import 'contacts_screen.dart';
import 'avis_screen.dart'; // → Ces fichiers doivent exister
// import 'package:bwplus/screens/reservation_hotel_screen.dart'; // Ne pas dupliquer si déjà importé

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    AvisScreen(),
    ContactsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFF3D000C),
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Avis'),
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: 'Contacts'),
        ],
      ),
    );
  }
}

// HomeScreen avec AppBar personnalisée (utilisée après login)
class HomeScreenWithAppBar extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/best2.jpeg',
              height: 30,
            ),
            SizedBox(width: 10),
            Text('Best Western PLUS Soaho Douala'),
          ],
        ),
      ),
      body: HomeScreen(), // HomeScreen gère les onglets/pages
    );
  }
}
