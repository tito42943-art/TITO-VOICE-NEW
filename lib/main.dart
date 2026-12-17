
import 'package:flutter/material.dart';

void main() {
  runApp(const TitoLive());
}

class TitoLive extends StatelessWidget {
  const TitoLive({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TITO LIVE',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101020),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF3D81),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF19192D),
        title: const Text(
          'TITO LIVE',
          style: TextStyle(
            color: Color(0xFFFF3D81),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const Text(
            'أهلاً بيك في TITO LIVE',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'غرف صوتية مباشرة',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                roomCard('غرفة الأصدقاء', '8 متصلين'),
                roomCard('غرفة السهر', '12 متصل'),
                roomCard('غرفة التعارف', '5 متصلين'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF19192D),
        selectedItemColor: const Color(0xFFFF3D81),
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic),
            label: 'الغرف',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }

  Widget roomCard(String name, String users) {
    return Card(
      color: const Color(0xFF20203A),
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFFF3D81),
          child: Icon(Icons.mic, color: Colors.white),
        ),
        title: Text(name),
        subtitle: Text(users),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white70,
        ),
      ),
    );
  }
}
