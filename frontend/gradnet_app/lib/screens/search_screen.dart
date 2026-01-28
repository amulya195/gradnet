import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    final filteredStudents = students
        .where((s) => s.toLowerCase().contains(query.toLowerCase()))
        .toList();

    final filteredEvents = events
        .where((e) => e.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: "Search students or events",
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => query = v),
          ),
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Students",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          ...filteredStudents.map((s) => ListTile(title: Text(s))),
          const Divider(),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Events",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          ...filteredEvents.map((e) => ListTile(title: Text(e))),
        ],
      ),
    );
  }
}
