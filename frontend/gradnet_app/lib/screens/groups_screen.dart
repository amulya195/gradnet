import 'package:flutter/material.dart';

class GroupsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Campus Groups")),
      body: ListView(
        children: const [
          ListTile(title: Text("DSATM Coding Club")),
          ListTile(title: Text("AI & ML Society")),
          ListTile(title: Text("Hackathon Team")),
        ],
      ),
    );
  }
}
