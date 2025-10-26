import 'package:flutter/material.dart';
import '../second_page.dart';
import '../features/home/index.dart';

class STT extends StatefulWidget {
  const STT({super.key});

  @override
  State<STT> createState() => _STTState();
}

class _STTState extends State<STT> {
  bool showLogin = false;
  bool isAgreed = false;
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B83A7),
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: showLogin
              ? buildLoginPage(context)
              : buildWelcomePage(context),
        ),
      ),
    );
  }

  Widget buildWelcomePage(BuildContext context) {
    return Column(
      key: const ValueKey('welcome'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/aruna_2.jpg', width: 120),
        const SizedBox(height: 20),
        const Text(
          'ARUNA',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'TRANSLASI SUARA DUA ARAH UNTUK TUNARUNGU',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 50),
        ElevatedButton(
          onPressed: () {
            setState(() {
              showLogin = true;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5CA8C9),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25)),
            minimumSize: const Size(300, 45),
          ),
          child: const Text(
            'MASUK',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
        const SizedBox(height: 15),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SecondPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF91C9D9),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25)),
            minimumSize: const Size(300, 45),
          ),
          child: const Text(
            'BUAT AKUN BARU',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget buildLoginPage(BuildContext context) {
    return Container(
      key: const ValueKey('login'),
      width: 340,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'NAMA PENGGUNA',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B83A7),
            ),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: usernameController,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF6EC1E4),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'KATA SANDI',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B83A7),
            ),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: passwordController,
            obscureText: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF6EC1E4),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Checkbox(
                value: isAgreed,
                onChanged: (value) {
                  setState(() {
                    isAgreed = value ?? false;
                  });
                },
                activeColor: const Color(0xFF3B83A7),
              ),
              const Text(
                'Saya menyetujui syarat dan ketentuan',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              String username = usernameController.text.trim();
              String password = passwordController.text.trim();

              if (username.isEmpty || password.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:
                        Text('Nama pengguna dan kata sandi harus diisi!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

  
              if (password.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Kata sandi harus minimal 6 karakter!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              if (!isAgreed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Anda harus menyetujui syarat dan ketentuan!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(firstName: username),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B83A7),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              minimumSize: const Size(double.infinity, 45),
            ),
            child: const Text(
              'MASUK',
              style: TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(height: 15),
          TextButton(
            onPressed: () {
              setState(() {
                showLogin = false;
              });
            },
            child: const Text(
              'Kembali',
              style: TextStyle(color: Color(0xFF3B83A7)),
            ),
          ),
        ],
      ),
    );
  }
}
