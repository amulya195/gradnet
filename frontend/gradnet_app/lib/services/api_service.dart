import '../data/mock_data.dart';

class ApiService {
  Future<List<Post>> fetchFeed() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return posts;
  }

  Future<void> createPost(Post post) async {
    await Future.delayed(const Duration(milliseconds: 300));
    posts.insert(0, post);
  }

  Future<void> toggleLike(Post post) async {
    post.liked = !post.liked;
    post.liked ? post.likes++ : post.likes--;
  }

  Future<void> toggleSave(Post post) async {
    post.saved = !post.saved;
  }

  Future<void> addComment(Post post, String comment) async {
    post.comments.add(comment);
  }
}
