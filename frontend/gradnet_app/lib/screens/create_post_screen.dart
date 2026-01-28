import 'dart:html' as html;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../data/mock_data.dart';

class CreatePostScreen extends StatefulWidget {
  final Function(Post) onPost;
  const CreatePostScreen({super.key, required this.onPost});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final controller = TextEditingController();
  Uint8List? imageBytes;

  // 🆕 Event-related controllers
  bool isEvent = false;
  final eventTitleCtrl = TextEditingController();
  final eventDateCtrl = TextEditingController();
  final eventDeptCtrl = TextEditingController();
  final eventDescCtrl = TextEditingController();

  void pickImage() {
    final upload = html.FileUploadInputElement();
    upload.accept = 'image/*';
    upload.click();

    upload.onChange.listen((event) {
      final file = upload.files!.first;
      final reader = html.FileReader();

      reader.readAsArrayBuffer(file);
      reader.onLoadEnd.listen((_) {
        setState(() {
          imageBytes = reader.result as Uint8List;
        });
      });
    });
  }

  // 📷 QR Scanner / QR Attach (Web-safe)
  void openQrScanner() {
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
              "Add / Scan QR",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 🔲 Scanner placeholder
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: const Center(
                child: Text(
                  "📷 QR Scanner\n(Web preview)",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 🔳 Sample QR
            QrImageView(
              data: "GRADNET_EVENT_SAMPLE",
              size: 160,
              backgroundColor: Colors.white,
            ),

            const SizedBox(height: 12),
            Text(
              "QR will be linked to your event/post",
              style: TextStyle(color: Colors.grey.shade600),
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Done"),
            ),
          ],
        ),
      ),
    );
  }

  void submitPost() {
    final post = Post(
      user: "You",
      content: controller.text,
      imageBytes: imageBytes,
    );

    widget.onPost(post);

    if (isEvent) {
      final event = Event(
        title:
            eventTitleCtrl.text.isNotEmpty ? eventTitleCtrl.text : "Campus Event",
        date: eventDateCtrl.text.isNotEmpty ? eventDateCtrl.text : "TBA",
        department:
            eventDeptCtrl.text.isNotEmpty ? eventDeptCtrl.text : "General",
        description: eventDescCtrl.text.isNotEmpty
            ? eventDescCtrl.text
            : "User created event",
      );

      events.insert(0, event);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF3B82F6);

    return Scaffold(
      appBar: AppBar(title: const Text("Create Post")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📝 Post content
            TextField(
              controller: controller,
              decoration:
                  const InputDecoration(hintText: "What's happening?"),
            ),

            const SizedBox(height: 12),

            // 🖼️ Preview image
            if (imageBytes != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.memory(
                  imageBytes!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 12),

            // 🧩 Event toggle
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text("This post is an Event 🎟️"),
              value: isEvent,
              activeColor: primaryBlue,
              onChanged: (v) => setState(() => isEvent = v),
            ),

            if (isEvent) ...[
              const SizedBox(height: 8),
              TextField(
                controller: eventTitleCtrl,
                decoration:
                    const InputDecoration(labelText: "Event Title"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: eventDateCtrl,
                decoration:
                    const InputDecoration(labelText: "Date (e.g. Feb 20)"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: eventDeptCtrl,
                decoration:
                    const InputDecoration(labelText: "Department"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: eventDescCtrl,
                maxLines: 3,
                decoration:
                    const InputDecoration(labelText: "Event Description"),
              ),
            ],

            const SizedBox(height: 16),

            // 🔘 Actions
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.image),
                  onPressed: pickImage,
                ),
                IconButton(
                  icon: const Icon(Icons.qr_code_scanner),
                  tooltip: "Add / Scan QR",
                  onPressed: openQrScanner,
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: submitPost,
                  child: const Text("Post"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
