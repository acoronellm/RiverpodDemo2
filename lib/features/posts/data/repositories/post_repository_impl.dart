import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_datasource.dart';
import '../datasources/post_remote_datasource.dart';

class PostRepositoryImpl
    implements PostRepository {

  final PostRemoteDataSource remoteDataSource;
  final PostLocalDataSource localDataSource;

  PostRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Post>> getPosts() async {

    final cachedPosts =
        await localDataSource.getCachedPosts();

    if (cachedPosts.isNotEmpty) {

      return cachedPosts;
    }

    final remotePosts =
        await remoteDataSource.getPosts();

    await localDataSource.cachePosts(
      remotePosts,
    );

    return remotePosts;
  }
}