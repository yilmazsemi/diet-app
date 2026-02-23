import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showWelcome = true;

  final List<Map<String, dynamic>> _categories = [
    {
      'title': 'Boy & Kilo',
      'icon': Icons.monitor_weight,
      'color': Colors.orange,
    },
    {'title': 'Diyetler', 'icon': Icons.book, 'color': Colors.purple},
    {'title': 'Yemekler', 'icon': Icons.fastfood, 'color': Colors.red},
    {'title': 'Aktivite', 'icon': Icons.directions_run, 'color': Colors.blue},
    {'title': 'Rapor', 'icon': Icons.bar_chart, 'color': Colors.teal},
    {'title': 'Profil', 'icon': Icons.person, 'color': Colors.green},
  ];

  void _onCategoryTap(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CategoryDetailScreen(title: title)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DİYETİM',
          style: TextStyle(
            color: Colors.white, // Beyaz yazı
            fontSize: 24, // Büyük font
            fontWeight: FontWeight.bold, // Kalın yazı
            letterSpacing: 1.5, // Harf aralığı
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
        elevation: 4, // Hafif gölge
      ),
      body: _showWelcome ? _buildWelcomeScreen() : _buildCategoryScreen(),
    );
  }

  // ---------------- Welcome Screen ----------------
  Widget _buildWelcomeScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.fastfood, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'Hoş geldin 👋',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Bugünkü hedeflerini takip etmeye hazır mısın?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showWelcome = false;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Devam Et',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Category Grid ----------------
  Widget _buildCategoryScreen() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        itemCount: _categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final color = category['color'] ?? Colors.grey; // null güvenliği

          return GestureDetector(
            onTap: () => _onCategoryTap(category['title']),
            child: Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(category['icon'], size: 50, color: color),
                  const SizedBox(height: 10),
                  Text(
                    category['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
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

// ---------------- Category Detail Page ----------------
class CategoryDetailScreen extends StatelessWidget {
  final String title;
  const CategoryDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.green),
      body: Center(
        child: Text(
          '$title sayfası burada olacak',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
