import 'dart:typed_data';

/// ================= POSTS =================

class Post {
  final String user;
  final String content;

  Uint8List? imageBytes; // web-safe image
  int likes;
  bool liked;
  bool saved;
  bool reposted;
  List<String> comments;

  Post({
    required this.user,
    required this.content,
    this.imageBytes,
    this.likes = 0,
    this.liked = false,
    this.saved = false,
    this.reposted = false,
    List<String>? comments,
  }) : comments = comments ?? [];
}

/// ================= EVENTS =================

class Event {
  final String title;
  final String date;
  final String department;
  final String description;
  bool registered;

  Event({
    required this.title,
    required this.date,
    required this.department,
    required this.description,
    this.registered = false,
  });
}

/// ================= GLOBAL DATA =================

// 🔹 Auto-generated posts
final List<Post> posts = [
  Post(user: "Amit", content: "DSATM Hackathon 🔥"),
  Post(user: "Sneha", content: "Flutter Workshop Tomorrow 🚀"),
  Post(user: "Rahul", content: "Placements prep 💪"),
];

// 🔹 Events
final List<Event> events = [
  Event(
    title: "AptiCore Test",
    date: "Feb 10",
    department: "CSE",
    description:
        "Aptitude-based placement preparation test focusing on logical reasoning, quantitative aptitude, and verbal skills.",
  ),
  Event(
    title: "24hr Hackathon",
    date: "Feb 18",
    department: "ISE",
    description:
        "A 24-hour coding marathon where teams build innovative solutions to real-world problems.",
  ),
];

// ✅ REGISTERED EVENTS (THIS WAS MISSING)
final List<Event> registeredEvents = [];
