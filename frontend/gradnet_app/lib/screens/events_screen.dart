import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../data/mock_data.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  static const Color primaryBlue = Color(0xFF3B82F6);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ℹ️ Info row
  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: primaryBlue),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  // 📱 Confirm Registration Sheet (QR + Button)
  void _confirmRegistration(Event event) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Confirm Event Registration",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            QrImageView(
              data: "EVENT:${event.title}|USER:testuser@dsatm.edu.in",
              size: 220,
              backgroundColor: Colors.white,
            ),

            const SizedBox(height: 12),
            const Text(
              "Scan QR at the venue OR confirm below",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    event.registered = true;
                    registeredEvents.add(event);
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Successfully registered for ${event.title} 🎉",
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Confirm Registration",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];

        return FadeTransition(
          opacity: CurvedAnimation(
            parent: _controller,
            curve: Interval(index * 0.1, 1, curve: Curves.easeIn),
          ),
          child: Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🏷️ Title
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // 📅 Meta
                  Text(
                    "${event.date} • ${event.department}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 12),

                  // 📖 Description
                  Text(
                    event.description,
                    style: const TextStyle(fontSize: 15),
                  ),

                  const SizedBox(height: 14),

                  // ℹ️ Details
                  _infoRow(Icons.schedule, "Timing: 10:00 AM – 4:00 PM"),
                  _infoRow(Icons.location_on, "Location: Main Seminar Hall"),
                  _infoRow(Icons.code,
                      "About: Coding contest, quizzes, hackathon"),

                  const SizedBox(height: 16),

                  // 🔘 Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(
                        label: Text(
                          event.registered ? "Registered" : "Open",
                        ),
                        backgroundColor: event.registered
                            ? Colors.green.shade100
                            : Colors.blue.shade100,
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              event.registered ? Colors.grey : primaryBlue,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: event.registered
                            ? null
                            : () => _confirmRegistration(event),
                        child: const Text("Register"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
