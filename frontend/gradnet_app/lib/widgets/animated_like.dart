import 'package:flutter/material.dart';

class AnimatedLike extends StatefulWidget {
  final bool liked;
  final VoidCallback onTap;

  const AnimatedLike({super.key, required this.liked, required this.onTap});

  @override
  State<AnimatedLike> createState() => _AnimatedLikeState();
}

class _AnimatedLikeState extends State<AnimatedLike>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      lowerBound: 0.8,
      upperBound: 1.2,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: controller,
      child: IconButton(
        icon: Icon(
          widget.liked ? Icons.favorite : Icons.favorite_border,
          color: widget.liked ? Colors.red : Colors.white,
        ),
        onPressed: () {
          controller.forward(from: 0.8);
          widget.onTap();
        },
      ),
    );
  }
}
