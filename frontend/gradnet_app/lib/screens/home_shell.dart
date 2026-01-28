import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'feed_screen.dart';
import 'events_screen.dart';
import 'profile_screen.dart';
import 'create_post_screen.dart';

class HomeShell extends StatefulWidget {
  final VoidCallback toggleTheme;
  final VoidCallback onLogout;

  const HomeShell({
    super.key,
    required this.toggleTheme,
    required this.onLogout,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  void addPost(Post post) {
    setState(() {
      posts.insert(0, post);
      index = 0; // go back to feed after posting
    });
  }

  late final pages = [
    const FeedScreen(),
    const EventsScreen(),
    ProfileScreen(onLogout: widget.onLogout),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GradNet"),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),

      body: pages[index],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreatePostScreen(onPost: addPost),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Feed"),
          BottomNavigationBarItem(
              icon: Icon(Icons.event), label: "Events"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
