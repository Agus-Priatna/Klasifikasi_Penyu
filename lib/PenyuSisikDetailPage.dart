import 'package:flutter/material.dart';

class PenyuSisikDetailPage extends StatelessWidget {
  const PenyuSisikDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Penyu Sisik'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/images/penyu_sisik.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16.0),
            const Text(
              'Penyu Sisik',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Penyu sisik adalah spesies penyu yang terancam punah dengan status kritis dalam famili Cheloniidae. Penyu ini adalah satu-satunya spesies dalam genusnya. Spesies ini memiliki distribusi di seluruh dunia, dengan dua subspesies ditemukan di Atlantik dan Pasifik. Eretmochelys imbricata imbricata adalah subspesies Atlantik, sedangkan Eretmochelys imbricata bissa adalah subspesies Indo-Pasifik.',
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Penyu sisik menyerupai penyu laut lainnya. Secara umum, ia memiliki bentuk tubuh yang pipih, karapas (cangkang punggung) yang protektif, dan sirip yang disesuaikan untuk berenang di perairan terbuka. Ciri pembeda dari Eretmochelys imbricata adalah paruhnya yang melengkung dengan bibir atas yang menonjol serta tampilan tepi cangkangnya yang bergerigi. Warna cangkangnya dapat berubah tergantung pada suhu air. Meskipun mereka menghabiskan sebagian besar hidup mereka di perairan terbuka, mereka juga mendiami laguna dangkal dan terumbu karang',
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Praktik penangkapan ikan oleh manusia telah menyebabkan populasi Eretmochelys imbricata menjadi sangat terancam punah. World Conservation Union (Persatuan Konservasi Dunia) telah mengklasifikasikan penyu sisik sebagai spesies yang sangat terancam punah. Cangkang penyu sisik adalah sumber utama bahan sisik penyu (tortoiseshell) yang digunakan untuk dekorasi atau ornamen. Convention on International Trade in Endangered Species (Konvensi Perdagangan Internasional Spesies Terancam Punah) melarang penangkapan dan perdagangan penyu sisik serta produk yang berasal dari mereka.',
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