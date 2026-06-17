import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsScreen extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {
      'service': 'Réception',
      'phone': '+237676030261',
      'icon': 'hotel',
    },
    {
      'service': 'Bar & Restaurant',
      'phone': '+237670159011',
      'icon': 'restaurant',
    },
    {
      'service': 'Conciergerie',
      'phone': '+237655555555',
      'icon': 'room_service',
    },
    {
      'service': 'Taxis',
      'phone': '+237688888888',
      'icon': 'local_taxi',
    },
    {
      'service': 'Urgences Médicales',
      'phone': '112',
      'icon': 'medical_services',
    },
  ];



  void _call(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      print('Impossible de lancer l’appel vers $phone');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: contacts.length,
      separatorBuilder: (_, __) => Divider(),
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ListTile(
          leading: Icon(_getIconData(contact['icon']!), color: Color(0xFF3D000C)),
          title: Text(contact['service']!),
          subtitle: Text(contact['phone']!),
          trailing: IconButton(
            icon: Icon(Icons.phone, color: Colors.green),
            onPressed: () => _call(contact['phone']!),
          ),
        );
      },
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'hotel':
        return Icons.hotel;
      case 'restaurant':
        return Icons.restaurant;
      case 'room_service':
        return Icons.room_service;
      case 'local_taxi':
        return Icons.local_taxi;
      case 'medical_services':
        return Icons.medical_services;
      default:
        return Icons.phone;
    }
  }
}
