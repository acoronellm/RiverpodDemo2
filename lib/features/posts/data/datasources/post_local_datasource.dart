import '../models/post_model.dart';

abstract class PostLocalDataSource {

  Future<void> cachePosts(
    List<PostModel> posts,
  );

  Future<List<PostModel>> getCachedPosts();
}