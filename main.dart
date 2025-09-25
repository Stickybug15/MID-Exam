import 'package:flutter/material.dart';
import 'package:my_app/about.dart';
void main() {
  runApp( MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    title:  'Global Reciprocal Colleges',
    theme: ThemeData(
      primarySwatch: Colors.red,
    ),
    home: ProfilePage(),
  );
  }
}
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light grey background
      appBar: AppBar(
        title: Text('Global Reciprocal Colleges'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0, // Remove shadow for clean look
      ),
        drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
    children: [
      DrawerHeader(
    decoration: const BoxDecoration(
      color: Colors.white,
    ),
    child: Image.network(
      'https://grc.edu.ph/wp-content/uploads/2020/08/LOGO_ORIGINAL-removebg-preview.png',
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Text(
    'missing logo',
      style: TextStyle(
      color: Colors.white,
      fontSize: 24,
        ),
      ),
      ),
      ),
    ListTile(
      leading: const Icon(Icons.home),
      title: const Text('HOME'),
      onTap: () {
      Navigator.pop(context);
      },
      ),
    ListTile(
      leading: const Icon(Icons.settings),
      title: const Text('SETTINGS'),
      onTap: () {
      Navigator.pop(context);
      },
      ),
    ListTile(
      leading: const Icon(Icons.info),
      title: const Text('ABOUT'),
      onTap: () {
      Navigator.pop(context);
      },
      ),
      ],
      ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.blue,
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5)
                    )
                  ]
              ),
              child: ClipOval(
                child: Image.network(
                  'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-1-outtqbqpk856bps1b2flel10mohe6mn3o2spk2u46o.jpg',
                  alignment: Alignment.topRight,
                  width: 150,
                  height: 15,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Touching Hearts, Renewing Minds, Transforming Lives",
                  style: TextStyle(fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                ),
            ),
            ),
            Image.asset(
            'assets/educ.jpg',
              width: 150,
              height: 150,
              alignment: Alignment.bottomLeft,
            ),
            Image.asset(
              'assets/business.jpg',
              width: 150,
              height: 150,
              alignment: Alignment.bottomRight,
            ),
          ],
        ),
      ),
    );
    }
  }

