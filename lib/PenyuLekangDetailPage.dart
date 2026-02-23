import 'package:flutter/material.dart';

class PenyuLekangDetailPage extends StatelessWidget {
  const PenyuLekangDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Penyu Lekang'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/images/penyu_lekang.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16.0),
            const Text(
              'Penyu Lekang',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Penyu lekang (Lepidochelys olivacea) merupakan spesies penyu yang hidup di perairan tropis dan subtropis yang berperairan dangkal. Penyu lekang ditemukan bertelur di Samudra Hindia, Samudra Pasifik, dan pantai di pulau-pulau besar. Bentuk tubuh penyu lekang tidak mengalami perubahan dengan bentuk nenek moyangnya 100 juta tahun yang lalu berdasarkan temuan fosilnya. Karapas penyu berfungsi untuk melindunginya dari faktor lingkungan. Kulit penyu lebih ringan dibandingkan kura-kura sehingga mereka begerak lebih cepat. Daya apung air mengurangi berat cangkang penyu sehingga hewan ini tidak keberatan membawa cangkangnya saat berenang di air.',
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 20.0),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006D82),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  minimumSize: const Size(120, 50),
                ),
                child: const Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}