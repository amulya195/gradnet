import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onLogout;

  const ProfileScreen({super.key, required this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    final savedPosts = posts.where((p) => p.saved).toList();
    final repostedPosts = posts.where((p) => p.reposted).toList();
    final featuredPosts = posts.where((p) => p.liked && p.likes >= 10).toList();

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= HEADER =================
              Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: primary,
                    child: const Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "testuser",
                        style:
                            TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "testuser@dsatm.edu.in",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ================= STATS =================
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Theme.of(context).cardColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _stat("Posts", posts.length),
                    _stat("Saved", savedPosts.length),
                    _stat("Events", registeredEvents.length),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ================= REGISTERED EVENTS =================
              const Text(
                "Registered Events 🎟️",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              if (registeredEvents.isEmpty)
                const Text(
                  "No registered events yet",
                  style: TextStyle(color: Colors.grey),
                ),

              ...registeredEvents.map(
                (event) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    leading: Icon(Icons.event, color: primary),
                    title: Text(event.title),
                    subtitle:
                        Text("${event.date} • ${event.department}"),
                    trailing: const Icon(Icons.qr_code),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ================= FEATURED POSTS =================
              const Text(
                "Featured ⭐",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (featuredPosts.isEmpty)
                const Text("No featured posts yet",
                    style: TextStyle(color: Colors.grey)),
              ...featuredPosts.map(
                (post) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(Icons.star, color: primary),
                    title: Text(post.content,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ================= SAVED POSTS =================
              const Text(
                "Saved Posts 📌",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (savedPosts.isEmpty)
                const Text("No saved posts",
                    style: TextStyle(color: Colors.grey)),
              ...savedPosts.map(
                (post) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(Icons.bookmark, color: primary),
                    title: Text(post.content,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ================= REPOSTED POSTS =================
              const Text(
                "Reposted 🔁",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (repostedPosts.isEmpty)
                const Text("No reposts yet",
                    style: TextStyle(color: Colors.grey)),
              ...repostedPosts.map(
                (post) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(Icons.repeat, color: primary),
                    title: Text(post.content,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ================= LOGOUT =================
              Center(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  onPressed: widget.onLogout,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stat(String label, int value) {
    return Column(
      children: [
        Text(value.toString(),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
