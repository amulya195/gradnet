import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GradNet'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF5F7FB),
              Color(0xFFE6ECFF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _postCard(
              name: 'CSE Department',
              content: 'Welcome to GradNet 🎉\nOnly verified DSATM students can access this platform.',
            ),
            _postCard(
              name: 'Placement Cell',
              content: '📢 Internship opportunities will be posted here.',
            ),
            _postCard(
              name: 'Student Council',
              content: '🎊 Freshers meetup this Friday!',
            ),
          ],
        ),
      ),
    );
  }

  Widget _postCard({required String name, required String content}) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF4B39EF),
              ),
            ),
            const SizedBox(height: 8),
            Text(content),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.favorite_border, size: 18),
                SizedBox(width: 12),
                Icon(Icons.comment_outlined, size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
