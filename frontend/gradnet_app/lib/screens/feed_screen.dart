import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'create_post_screen.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  static const Color primaryBlue = Color(0xFF3B82F6);
  final String currentUser = "Amulya";

  Widget postImage(Post post) {
    if (post.imageBytes != null) {
      return AspectRatio(
        aspectRatio: 1,
        child: Image.memory(post.imageBytes!, fit: BoxFit.cover),
      );
    }
    return const SizedBox();
  }

  // 🔤 Highlight @mentions
  Widget richText(String text) {
    final words = text.split(" ");
    return Wrap(
      children: words.map((w) {
        if (w.startsWith("@")) {
          return Text(
            "$w ",
            style: const TextStyle(
              color: primaryBlue,
              fontWeight: FontWeight.bold,
            ),
          );
        }
        return Text("$w ");
      }).toList(),
    );
  }

  // 💬 COMMENTS MODAL
  void openComments(Post post) {
    final inputCtrl = TextEditingController();
    String? replyingTo;
    int? editingIndex;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (context, setModal) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Comments",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              if (post.comments.isEmpty)
                const Text("No comments yet"),

              // 🧵 COMMENTS LIST
              ...post.comments.asMap().entries.map((entry) {
                final i = entry.key;
                final raw = entry.value;
                final parts = raw.split("|");

                final type = parts[0];
                final user = parts[1];
                final text = parts[2];
                int likes = int.parse(parts[3]);

                final isMine = user == currentUser;

                return Padding(
                  padding: EdgeInsets.only(left: type == "reply" ? 40 : 0),
                  child: Card(
                    elevation: 0,
                    color: Colors.transparent,
                    child: ListTile(
                      title: Text(
                        "$user ${type == "reply" ? "replied" : "commented"}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      subtitle: richText(text),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // ❤️ Like comment
                          IconButton(
                            icon: Icon(
                              Icons.favorite,
                              size: 18,
                              color: likes > 0 ? Colors.red : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                likes++;
                                post.comments[i] =
                                    "$type|$user|$text|$likes";
                              });
                            },
                          ),
                          Text("$likes"),

                          // 💬 Reply
                          IconButton(
                            icon: const Icon(Icons.reply, size: 18),
                            onPressed: () {
                              setModal(() {
                                replyingTo = user;
                              });
                            },
                          ),

                          // ✏️ Edit / 🗑 Delete
                          if (isMine)
                            PopupMenuButton<String>(
                              onSelected: (v) {
                                if (v == "edit") {
                                  setModal(() {
                                    editingIndex = i;
                                    inputCtrl.text = text;
                                  });
                                } else {
                                  setState(() {
                                    post.comments.removeAt(i);
                                  });
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                    value: "edit", child: Text("Edit")),
                                PopupMenuItem(
                                    value: "delete", child: Text("Delete")),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 8),

              // ✍️ INPUT
              TextField(
                controller: inputCtrl,
                decoration: InputDecoration(
                  hintText: editingIndex != null
                      ? "Edit comment"
                      : replyingTo != null
                          ? "Replying to @$replyingTo"
                          : "Add a comment",
                ),
              ),

              const SizedBox(height: 8),

              ElevatedButton(
                onPressed: () {
                  if (inputCtrl.text.trim().isEmpty) return;

                  setState(() {
                    if (editingIndex != null) {
                      final old = post.comments[editingIndex!].split("|");
                      post.comments[editingIndex!] =
                          "${old[0]}|$currentUser|${inputCtrl.text}|${old[3]}";
                      editingIndex = null;
                    } else if (replyingTo != null) {
                      post.comments.add(
                        "reply|$currentUser|${inputCtrl.text}|0",
                      );
                      replyingTo = null;
                    } else {
                      post.comments.add(
                        "comment|$currentUser|${inputCtrl.text}|0",
                      );
                    }
                  });

                  inputCtrl.clear();
                },
                child: const Text("Post"),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryBlue,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreatePostScreen(
                onPost: (p) {
                  setState(() {
                    posts.insert(0, p);
                  });
                },
              ),
            ),
          );
        },
      ),

      // 🖥️ CENTERED FEED
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 16),
            itemCount: posts.length,
            itemBuilder: (context, i) {
              final post = posts[i];

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: Text(
                        post.user,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    postImage(post),

                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(post.content),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          icon: Icon(
                            post.liked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: post.liked ? Colors.red : null,
                          ),
                          onPressed: () {
                            setState(() {
                              post.liked = !post.liked;
                              post.liked
                                  ? post.likes++
                                  : post.likes--;
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.comment),
                          onPressed: () => openComments(post),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.repeat,
                            color: post.reposted ? primaryBlue : null,
                          ),
                          onPressed: () {
                            setState(() {
                              post.reposted = !post.reposted;
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            post.saved
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            color: post.saved ? primaryBlue : null,
                          ),
                          onPressed: () {
                            setState(() {
                              post.saved = !post.saved;
                            });
                          },
                        ),
                      ],
                    ),

                    Padding(
                      padding:
                          const EdgeInsets.only(left: 16, bottom: 10),
                      child: Text(
                        "${post.likes} likes",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
