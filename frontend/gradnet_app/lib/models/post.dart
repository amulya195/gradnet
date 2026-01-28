import 'user.dart';

class PostModel {
  final UserModel user;
  final String content;
  final String image;
  int likes;
  int comments;
  int reposts;

  PostModel({
    required this.user,
    required this.content,
    required this.image,
    this.likes = 0,
    this.comments = 0,
    this.reposts = 0,
  });
}
