import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class AnimatedActionRow extends StatefulWidget {
  final Post post;
  final VoidCallback onComment;
  final VoidCallback onRepost;

  const AnimatedActionRow({
    super.key,
    required this.post,
    required this.onComment,
    required this.onRepost,
  });

  @override
  State<AnimatedActionRow> createState() => _AnimatedActionRowState();
}

class _AnimatedActionRowState extends State<AnimatedActionRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
    _scale = Tween<double>(begin: 1, end: 1.4).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void toggleLike() {
    setState(() {
      widget.post.liked = !widget.post.liked;
      widget.post.liked ? widget.post.likes++ : widget.post.likes--;
    });
    _controller.forward().then((_) => _controller.reverse());
  }

  void toggleSave() {
    setState(() {
      widget.post.saved = !widget.post.saved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ScaleTransition(
          scale: _scale,
          child: IconButton(
            icon: Icon(
              widget.post.liked ? Icons.favorite : Icons.favorite_border,
              color: widget.post.liked ? Colors.red : null,
            ),
            onPressed: toggleLike,
          ),
        ),
        Text("${widget.post.likes}"),
        IconButton(
          icon: const Icon(Icons.comment),
          onPressed: widget.onComment,
        ),
        IconButton(
          icon: const Icon(Icons.repeat),
          onPressed: widget.onRepost,
        ),
        const Spacer(),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: IconButton(
            key: ValueKey(widget.post.saved),
            icon: Icon(
              widget.post.saved ? Icons.bookmark : Icons.bookmark_border,
              color: widget.post.saved ? Colors.deepPurple : null,
            ),
            onPressed: toggleSave,
          ),
        ),
      ],
    );
  }
}
