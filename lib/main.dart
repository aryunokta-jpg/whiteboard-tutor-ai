import 'package:flutter/material.dart';

void main() {
  runApp(const TutorApp());
}

class TutorApp extends StatelessWidget {
  const TutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Whiteboard and Tutor AI',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Whiteboard and Tutor AI'),
        backgroundColor: const Color(0xFF17395E),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF17395E),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.school, color: Colors.white, size: 40),
                SizedBox(height: 12),
                Text(
                  'Selamat datang!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Mari belajar bersama AI.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Menu Pembelajaran',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const FeatureTile(
            icon: Icons.chat,
            title: 'AI Tutor',
            subtitle: 'Belajar bersama guru AI',
          ),
          const FeatureTile(
            icon: Icons.draw,
            title: 'Whiteboard',
            subtitle: 'Menulis dan menggambar',
          ),
          const FeatureTile(
            icon: Icons.camera_alt,
            title: 'AI Camera',
            subtitle: 'Membaca soal dari foto',
          ),
          const FeatureTile(
            icon: Icons.assignment,
            title: 'Exam Simulator',
            subtitle: 'Latihan dan ujian',
          ),
          const SizedBox(height: 20),
          const Text(
            'Pengaturan Pembelajaran',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text('Pilih jenjang pendidikan:'),
          const SizedBox(height: 8),
          const LevelSelector(),
        ],
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue, size: 30),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class LevelSelector extends StatefulWidget {
  const LevelSelector({super.key});

  @override
  State<LevelSelector> createState() => _LevelSelectorState();
}

class _LevelSelectorState extends State<LevelSelector> {
  String level = 'SD';

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: level,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
      ),
      items: ['SD', 'SMP', 'SMA']
          .map((item) => DropdownMenuItem(
                value: item,
                child: Text(item),
              ))
          .toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => level = value);
        }
      },
    );
  }
}
