import 'package:flutter/material.dart';
import 'chat_detail_page.dart'; // halaman tujuan saat chat ditekan

class ChatKomunitasPage extends StatelessWidget {
  const ChatKomunitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chats = [
      {
        'name': 'Eren Yeager',
        'message': 'Hai apa kabar ?',
        'time': '13.09',
        'icon': 'person',
      },
      {
        'name': 'Mikasa Acke',
        'message': 'Selamat Pagi',
        'time': '08.00',
        'icon': 'person',
      },
      {
        'name': 'Grup guru slb',
        'message': '+62.01123456: halo',
        'time': '06.56',
        'icon': 'group',
      },
      {
        'name': 'Mabar Kuy!',
        'message': 'Reyroblok: P mabar',
        'time': 'Yesterday',
        'icon': 'group',
      },
      {
        'name': 'Akilajamet',
        'message': 'Apa Pr kemarin?',
        'time': 'Yesterday',
        'icon': 'person',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF3B83A7),

      appBar: AppBar(
        backgroundColor: const Color(0xFF3B83A7),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Komunitas',
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.account_circle, color: Colors.black, size: 30),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xF2FFFFFF), // 95% opacity putih
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Icon(
                    chat['icon'] == 'group' ? Icons.group : Icons.person,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  chat['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(chat['message']!),
                trailing: Text(
                  chat['time']!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ChatDetailPage(chatName: chat['name']!),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        color: const Color(0xFF76C6D3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
            IconButton(
              icon: const Icon(Icons.help_outline, color: Colors.white, size: 30),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.group, color: Colors.white, size: 30),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white, size: 30),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
