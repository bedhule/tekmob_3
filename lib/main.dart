import 'package:flutter/material.dart';

void main() {
  runApp(const MyListApp());
}

class MyListApp extends StatelessWidget {
  const MyListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student List',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> dataMahasiswa = const [
    {
      "nama": "Abdul Hakim",
      "deskripsi": "Alias Bedhule adalah Mahasiswa Sistem Informasi",
      "icon": Icons.person,
      "warna": Color(0xFF4A90E2),
      "detail":
          "Abdul Hakim alias bedhule adalah seorang mahasiswa Sistem Informasi juga pacar suci, orang ganteng dan gacor.",
    },
    {
      "nama": "Suci Sulistyowati",
      "deskripsi": "Pacar bedhule",
      "icon": Icons.phone_android,
      "warna": Color(0xFF27AE60),
      "detail":
          "Suci Sulistyowati adalah pacar bedhule.",
    },
      {
        "nama": "Haidar Hammam",
        "deskripsi": "Teman bedhule",
        "icon": Icons.computer,
        "warna": Color(0xFFE67E22),
        "detail":
            "Haidar Hammam adalah teman bedhule.",
      },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student List",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      // LISTVIEW
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dataMahasiswa.length,
        itemBuilder: (context, index) {
          final item = dataMahasiswa[index];

          return GestureDetector(
            onTap: () {

              // NAVIGASI KE PAGE DETAIL
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    nama: item["nama"],
                    deskripsi: item["deskripsi"],
                    detail: item["detail"],
                    icon: item["icon"],
                    warna: item["warna"],
                  ),
                ),
              );
            },

            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              // ROW
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // AVATAR
                  Container(
                    width: 60,
                    height: 60,

                    decoration: BoxDecoration(
                      color: item["warna"].withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Icon(
                      item["icon"],
                      color: item["warna"],
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // EXPANDED
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // JUDUL
                        Text(
                          item["nama"],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // DESKRIPSI
                        Text(
                          item["deskripsi"],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ROW BAWAH
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 10,
                              color: item["warna"],
                            ),

                            const SizedBox(width: 6),

                            Text(
                              "Tap to see detail",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),

                            const Spacer(),

                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.grey.shade500,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// PAGE DETAIL
class DetailPage extends StatelessWidget {
  final String nama;
  final String deskripsi;
  final String detail;
  final IconData icon;
  final Color warna;

  const DetailPage({
    super.key,
    required this.nama,
    required this.deskripsi,
    required this.detail,
    required this.icon,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Page"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 30),

            // ICON BESAR
            Container(
              width: 120,
              height: 120,

              decoration: BoxDecoration(
                color: warna.withOpacity(0.15),
                shape: BoxShape.circle,
              ),

              child: Icon(
                icon,
                size: 60,
                color: warna,
              ),
            ),

            const SizedBox(height: 30),

            // NAMA
            Text(
              nama,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            // DESKRIPSI
            Text(
              deskripsi,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // DETAIL CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Text(
                detail,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}