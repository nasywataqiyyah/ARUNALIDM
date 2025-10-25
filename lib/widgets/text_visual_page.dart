import 'package:flutter/material.dart';
import 'text_visual_2.dart'; // pastikan file ini ada di folder yang sama

class TextVisualPage extends StatefulWidget {
  const TextVisualPage({super.key});

  @override
  State<TextVisualPage> createState() => _TextVisualPageState();
}

class _TextVisualPageState extends State<TextVisualPage> {
  String inputText = '';

  void _addLetter(String letter) {
    setState(() {
      inputText += letter;
    });
  }

  void _deleteLetter() {
    if (inputText.isNotEmpty) {
      setState(() {
        inputText = inputText.substring(0, inputText.length - 1);
      });
    }
  }

  void _addSpace() {
    setState(() {
      inputText += ' ';
    });
  }

  void _goToNextPage() {
    if (inputText.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TextVisual2Page(text: inputText),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan teks terlebih dahulu sebelum lanjut!'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
          'Teks To Visual',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.account_circle, color: Colors.black, size: 30),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'Masukkan Teks',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 20,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              margin: const EdgeInsets.symmetric(horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                inputText.isEmpty ? '' : inputText,
                style: const TextStyle(fontSize: 22, color: Colors.black),
              ),
            ),
            const SizedBox(height: 30),

            // Keyboard Layout
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildRow('ABCDE'),
                  const SizedBox(height: 10),
                  _buildRow('FGHIJ'),
                  const SizedBox(height: 10),
                  _buildRow('KLMNO'),
                  const SizedBox(height: 10),
                  _buildRow('PQRST'),
                  const SizedBox(height: 10),
                  _buildRow('UVWXY'),
                  const SizedBox(height: 10),

                  // Baris terakhir: Z, SPASI, DELETE, ENTER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildKey('Z'),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _addSpace,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6EC5D2),
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('SPASI'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _deleteLetter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6EC5D2),
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('DELETE'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _goToNextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('ENTER'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        color: const Color(0xFF6EC5D2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Icon(Icons.home, color: Colors.white, size: 30),
            Icon(Icons.help_outline, color: Colors.white, size: 30),
            Icon(Icons.group, color: Colors.white, size: 30),
            Icon(Icons.settings, color: Colors.white, size: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String letters) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: letters.split('').map((e) => _buildKey(e)).toList(),
    );
  }

  Widget _buildKey(String letter) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        onPressed: () => _addLetter(letter),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6EC5D2),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          letter,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
    );
  }
}
