class Post {
  final String username;
  final String content;
  final String time;
  int likes;
  bool isLiked;
  bool isSaved;

  Post({
    required this.username,
    required this.content,
    required this.time,
    this.likes = 0,
    this.isLiked = false,
    this.isSaved = false,
  });
}
