import 'package:flutter/material.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  final List<Map<String, String>> jadwal = const [
    {"hari": "Senin", "mata_kuliah": "Pemrograman Mobile", "jam": "08:00 - 10:00", "tempat": "Lab A - Ruang 1", "dosen": "Mr. A"},
    {"hari": "Selasa", "mata_kuliah": "Basis Data", "jam": "10:00 - 12:00", "tempat": "Gedung A - Ruang 1", "dosen": "Mrs. B"},
    {"hari": "Rabu", "mata_kuliah": "Kecerdasan Buatan", "jam": "13:00 - 15:00", "tempat": "Gedung A - Ruang 1", "dosen": "Mr. C"},
    {"hari": "Kamis", "mata_kuliah": "Sistem Operasi", "jam": "09:00 - 11:00", "tempat": "Lab A - Ruang 1", "dosen": "Mr. D"},
    {"hari": "Jumat", "mata_kuliah": "Metodologi Penelitian", "jam": "08:00 - 10:00", "tempat": "Gedung A - Ruang 1", "dosen": "Mrs. E"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jadwal Kuliah"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: jadwal.length,
        itemBuilder: (context, index) {
          final item = jadwal[index];
          return Card(
            color: Colors.white,
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.blue),
              title: Text(item["mata_kuliah"]!),
              subtitle: Text("${item["hari"]} • ${item["jam"]} \n${item["tempat"]} \n${item["dosen"]}"), 
            ),
          );
        },
      ),
    );
  }
}
