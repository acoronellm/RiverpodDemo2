import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/datasources/post_local_datasource_impl.dart';
import '../../data/datasources/post_remote_datasource_impl.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';

final postRepositoryProvider =
    Provider<PostRepository>((ref) {

  final dio = Dio();

  final box = Hive.box('posts');

  return PostRepositoryImpl(

    remoteDataSource:
        PostRemoteDataSourceImpl(dio),

    localDataSource:
        PostLocalDataSourceImpl(box),
  );
});

final postsProvider =
    FutureProvider<List<Post>>((ref) async {

  return ref
      .read(postRepositoryProvider)
      .getPosts();
});