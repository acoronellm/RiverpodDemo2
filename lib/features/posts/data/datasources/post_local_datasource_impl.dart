import 'package:hive_flutter/hive_flutter.dart';

import '../models/post_model.dart';
import 'post_local_datasource.dart';

class PostLocalDataSourceImpl
    implements PostLocalDataSource {

  final Box box;

  PostLocalDataSourceImpl(this.box);

  @override
  Future<void> cachePosts(
    List<PostModel> posts,
  ) async {

    final data = posts
        .map((e) => e.toJson())
        .toList();

    await box.put(
      'posts_cache',
      data,
    );
  }

  @override
  Future<List<PostModel>> getCachedPosts() async {

    final data = box.get('posts_cache');

    if (data == null) {
      return [];
    }

    return (data as List)
        .map(
          (e) => PostModel.fromJson(
            Map<String, dynamic>.from(e),
          ),
        )
        .toList();
  }
}