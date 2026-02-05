import 'package:flutter/material.dart';
import 'chat_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MyPage(),
    );
  }
}


class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> chatData = [
      {"nama": "Felix Matthew Jonathan", "jam": "09:38", "foto": "foto1.jpeg", "pesan": "gimana uasnya? "},
      {"nama": "David", "jam": "11:57", "foto": "foto2.jpeg", "pesan": "badmin jam 10 ya"},
      {"nama": "Reno", "jam": "13:26", "foto": "foto3.jpeg", "pesan": "minggu ada acara apa?"},
      {"nama": "Frans", "jam": "16:17", "foto": "foto4.jpeg", "pesan": "kerjaan lu gimana?"},
      {"nama": "Alvin", "jam": "20:00", "foto": "foto5.jpeg", "pesan": "lgi ngapai bro?"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Aplikasi Chat")),
      body: ListView.builder(
        itemCount: chatData.length,
        itemBuilder: (context, index) {
          return ChatItem(
            nama: chatData[index]["nama"]!,
            jam: chatData[index]["jam"]!,
            foto: chatData[index]["foto"]!,
            pesan: chatData[index]["pesan"]!, 
          );
        },
      ),
    );
  }
}