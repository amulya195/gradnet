import 'package:flutter/material.dart';
import '../../models/post_model.dart';
import '../../theme/app_colors.dart';

class FeedPostCard extends StatefulWidget {
  final PostModel post;

  const FeedPostCard({super.key, required this.post});

  @override
  State<FeedPostCard> createState() => _FeedPostCardState();
}

class _FeedPostCardState extends State<FeedPostCard> {
  final TextEditingController _commentController = TextEditingController();

  void toggleLike() {
    setState(() {
      if (!widget.post.isLiked) {
        widget.post.likes++;
        widget.post.isLiked = true;
      }
    });
  }

  void toggleSave() {
    setState(() {
      widget.post.isSaved = !widget.post.isSaved;
    });
  }

  void addComment() {
    if (_commentController.text.isNotEmpty) {
      setState(() {
        widget.post.comments.add(_commentController.text);
        _commentController.clear();
      });
    }
  }

  void repost() {
    setState(() {
      widget.post.reposts++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBg,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.post.username,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary)),

            const SizedBox(height: 8),
            Text(widget.post.content,
                style: const TextStyle(color: AppColors.textSecondary)),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.favorite,
                    color: widget.post.isLiked
                        ? Colors.red
                        : Colors.white54,
                  ),
                  onPressed: toggleLike,
                ),
                Text("${widget.post.likes}"),

                IconButton(
                  icon: const Icon(Icons.comment, color: Colors.white54),
                  onPressed: () {},
                ),
                Text("${widget.post.comments.length}"),

                IconButton(
                  icon: const Icon(Icons.repeat, color: Colors.white54),
                  onPressed: repost,
                ),
                Text("${widget.post.reposts}"),

                IconButton(
                  icon: Icon(
                    widget.post.isSaved
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                    color: AppColors.blueJay,
                  ),
                  onPressed: toggleSave,
                ),
              ],
            ),

            const Divider(),

            TextField(
              controller: _commentController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Add a comment...",
                hintStyle: const TextStyle(color: Colors.white54),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send, color: AppColors.blueJay),
                  onPressed: addComment,
                ),
                border: InputBorder.none,
              ),
            ),

            for (var comment in widget.post.comments)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text("• $comment",
                    style:
                        const TextStyle(color: AppColors.textSecondary)),
              ),
          ],
        ),
      ),
    );
  }
}
