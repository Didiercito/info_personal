import 'package:flutter/material.dart';
import 'package:screen_protector/screen_protector.dart';
import 'contacts_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Bloquear screenshots
    _disableScreenshots();
  }

  @override
  void dispose() {
    // Permitir screenshots al salir
    _enableScreenshots();
    super.dispose();
  }

  void _disableScreenshots() async {
    await ScreenProtector.protectDataLeakageOn();
  }

  void _enableScreenshots() async {
    await ScreenProtector.protectDataLeakageOff();
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Perfil'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 80, color: Colors.white),
              ),
            ),
            SizedBox(height: 30),
            _buildInfoCard('Nombre Completo', 'Juan Pérez García'),
            SizedBox(height: 15),
            _buildInfoCard('Edad', '25 años'),
            SizedBox(height: 15),
            _buildInfoCard('Email', 'juan.perez@email.com'),
            SizedBox(height: 15),
            _buildInfoCard('Teléfono', '+52 961 123 4567'),
            SizedBox(height: 15),
            _buildInfoCard('Ciudad', 'Tuxtla Gutiérrez, Chiapas'),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ContactsScreen()),
                  );
                },
                icon: Icon(Icons.contacts),
                label: Text('Ver Mis Contactos'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Text(
              '$label: ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}