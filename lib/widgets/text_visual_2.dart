import 'package:flutter/material.dart';

class TextVisual2Page extends StatelessWidget {
  final String text;
  const TextVisual2Page({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final upperText = text.trim().toUpperCase();
    String imageAsset;

    // Tentukan gambar berdasarkan teks
    switch (upperText) {
      case 'KUCING':
        imageAsset = 'assets/images/kucing.png';
        break;
      case 'ANJING':
        imageAsset = 'assets/images/anjing.png';
        break;
      case 'BURUNG':
        imageAsset = 'assets/images/burung.png';
        break;
      case 'IKAN':
        imageAsset = 'assets/images/ikan.png';
        break;
      default:
        imageAsset = 'assets/images/notfound.png';
    }

    return Scaffold(
      backgroundColor: const Color(0xFF3A82A0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3A82A0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'haiiiiiiii',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              upperText,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x33000000), // 20% opacity hitam
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  imageAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text(
                'Kembali',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
