import 'package:flutter/material.dart';
import 'PenyuLekangDetailPage.dart';
import 'PenyuSisikDetailPage.dart';
import 'PenyuHijauDetailPage.dart';

class MyInfoPage extends StatelessWidget {
  const MyInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Information',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF006D82),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          TurtleSection(
            title: 'Penyu Hijau',
            description: 'Penyu hijau (Chelonia mydas) adalah penyu laut besar yang termasuk dalam keluarga Cheloniidae. Hewan ini adalah satu-satunya spesies dalam golongan Chelonia.',
            imagePath: 'assets/images/penyu_hijau.jpg',
          ),
          TurtleSection(
            title: 'Penyu Sisik',
            description: 'Penyu sisik adalah spesies penyu yang terancam punah dengan status kritis dalam famili Cheloniidae.',
            imagePath: 'assets/images/penyu_sisik.jpg',
          ),
          TurtleSection(
            title: 'Penyu Lekang',
            description: 'Penyu lekang (Lepidochelys olivacea) merupakan spesies penyu yang hidup di perairan tropis dan subtropis yang berperairan dangkal.',
            imagePath: 'assets/images/penyu_lekang.jpg',
          ),
        ],
      ),
    );
  }
}

class TurtleSection extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  const TurtleSection({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8.0),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              description,
              style: const TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 8.0),
            TextButton(
              onPressed: () {
                if (title == 'Penyu Sisik') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PenyuSisikDetailPage(),
                    ),
                  );
                }
                if (title == 'Penyu Hijau') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PenyuHijauDetailPage(),
                    ),
                  );
                }
                if (title == 'Penyu Lekang') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PenyuLekangDetailPage(),
                    ),
                  );
                }
              },
              child: const Text('Read More'),
            ),
          ],
        ),
      ),
    );
  }
}
