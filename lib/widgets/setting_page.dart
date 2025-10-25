import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B83A7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3B83A7),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pengaturan',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          children: [
            // =================== PROFILE SECTION ===================
            Column(
              children: [
                const CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/images/profile_icon.png'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'uwaaa',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'uwa123',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  height: 2,
                  width: double.infinity,
                  color: Colors.white24,
                ),
              ],
            ),
            const SizedBox(height: 25),

            // =================== MENU ITEMS ===================
            const SettingItem(
              icon: Icons.key,
              title: 'Akun',
              subtitle: 'Edit profil, Kata sandi, Email/ No.Hp, Keamanan',
            ),
            const SettingItem(
              icon: Icons.settings_suggest_outlined,
              title: 'Preferensi',
              subtitle: 'Bahasa isyarat, Audio, Subtitle/Teks, Tema',
            ),
            const SettingItem(
              icon: Icons.tune,
              title: 'Setelan Sistem',
              subtitle: 'Notifikasi, Panduan, Bahasa Aplikasi',
            ),
            const SettingItem(
              icon: Icons.more_horiz,
              title: 'Lainnya',
              subtitle: 'Tentang Aruna, Kebijakan Privasi',
            ),

            const SizedBox(height: 30),

            // =================== LOGOUT BUTTON ===================
            ElevatedButton.icon(
              onPressed: () {
                // Aksi logout di sini
              },
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text(
                'Keluar',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 45, vertical: 12),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// =================== CUSTOM WIDGET ===================
class SettingItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const SettingItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF4DA3D4).withValues(alpha: 0.3), // 💙 biru transparan
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF4DA3D4).withValues(alpha: 0.5), // 💙 biru terang
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 26),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.white70, size: 18),
        onTap: () {
          // Bisa diarahkan ke halaman tertentu nanti
        },
      ),
    );
  }
}
