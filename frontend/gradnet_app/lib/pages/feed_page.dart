import 'package:flutter/material.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _postCard("DSATM Hackathon", "24-hour coding event", "https://picsum.photos/400"),
        _postCard("Flutter Bootcamp", "Learn Flutter with experts", "https://picsum.photos/401"),
      ],
    );
  }

  Widget _postCard(String title, String desc, String img) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF1F1F3D), Color(0xFF25254A)],
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(img, height: 200, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(desc, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(Icons.favorite_border),
                    SizedBox(width: 8),
                    Icon(Icons.comment),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
