import 'package:flutter/material.dart';

class PenyuHijauDetailPage extends StatelessWidget {
  const PenyuHijauDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Penyu Hijau'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/images/penyu_hijau.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16.0),
            const Text(
              'Penyu Hijau',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Penyu hijau (Chelonia mydas) adalah penyu laut besar yang termasuk dalam keluarga Cheloniidae. Hewan ini adalah satu-satunya spesies dalam golongan Chelonia. Mereka hidup di semua laut tropis dan subtropis, terutama di Samudera Atlantik dan Samudera Pasifik. Namanya didapat dari lemak bewarna hijau yang terletak di bawah cangkang mereka. Jumlah Penyu Hijau semakin berkurang karena banyak diburu untuk diambil pelindung tubuhnya (karapaks dan plastron) sebagai hiasan, telurnya sebagai sumber protein tinggi dan obat, juga dagingnya sebagai bahan makanan. Penyu Hijau di tangkarkan di Ujung Genteng Sukabumi.',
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