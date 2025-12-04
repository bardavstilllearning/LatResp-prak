import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../controllers/auth.dart';
import 'login.dart';
import 'list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _username = '';
  final Auth _auth = Auth();

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  void _loadUsername() async {
    final String? user = await _auth.getUsername();
    setState(() {
      _username = user ?? 'User';
    });
  }

  void _logout() async {
    await _auth.logout();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Logout Berhasil!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  }

  void _navigateToList(String type) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ListPage(type: type)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hai, $_username!"),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMenuCard(
            title: 'News',
            description:
                'Get an overview of the latest Spaceflight news, from various sources! Easily link your users to the right websites.',
            lottieUrl:
                'https://assets5.lottiefiles.com/packages/lf20_4kx2q32n.json', // News animation
            onTap: () => _navigateToList('articles'),
          ),
          const SizedBox(height: 16),
          _buildMenuCard(
            title: 'Blogs',
            description:
                'Blogs often provide a more detailed overview of launches and missions. A must-have for the serious spaceflight enthusiast.',
            lottieUrl:
                'https://assets9.lottiefiles.com/packages/lf20_khzniaya.json', // Blog animation
            onTap: () => _navigateToList('blogs'),
          ),
          const SizedBox(height: 16),
          _buildMenuCard(
            title: 'Reports',
            description:
                'Space stations and other missions often publish their data. With SNAPI, you can include it in your app as well.',
            lottieUrl:
                'https://lottie.host/ab7a14ab-4f8b-4b6a-bf14-3791fb4a5a94/wE0tL7eW0h.json',
            onTap: () => _navigateToList('reports'),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required String description,
    required String lottieUrl,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      color: const Color(0xFFEDE7F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: Lottie.network(
                  lottieUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
