import 'package:flutter/material.dart';

class CreateEventScreen extends StatelessWidget {
  final name = TextEditingController();
  final date = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Event")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Event Name")),
            TextField(controller: date, decoration: const InputDecoration(labelText: "Date")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {"name": name.text, "date": date.text});
              },
              child: const Text("Create"),
            )
          ],
        ),
      ),
    );
  }
}
