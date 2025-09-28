import 'package:flutter/material.dart';
import 'package:screen_protector/screen_protector.dart';
import 'login_screen.dart';

class ContactsScreen extends StatefulWidget {
  @override
  _ContactsScreenState createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final List<Map<String, String>> _contacts = [
    {'name': 'María González', 'phone': '+52 961 111 2222', 'email': 'maria@email.com'},
    {'name': 'Carlos Rodríguez', 'phone': '+52 961 333 4444', 'email': 'carlos@email.com'},
    {'name': 'Ana Martínez', 'phone': '+52 961 555 6666', 'email': 'ana@email.com'},
    {'name': 'Luis Hernández', 'phone': '+52 961 777 8888', 'email': 'luis@email.com'},
    {'name': 'Sofia López', 'phone': '+52 961 999 0000', 'email': 'sofia@email.com'},
  ];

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
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Contactos'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                'Lista de Contactos Personales',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _contacts.length,
                itemBuilder: (context, index) {
                  final contact = _contacts[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(
                          contact['name']![0],
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        contact['name']!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.phone, size: 16, color: Colors.grey),
                              SizedBox(width: 5),
                              Text(contact['phone']!),
                            ],
                          ),
                          SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.email, size: 16, color: Colors.grey),
                              SizedBox(width: 5),
                              Text(contact['email']!),
                            ],
                          ),
                        ],
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back),
                label: Text('Volver a Mi Perfil'),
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
}