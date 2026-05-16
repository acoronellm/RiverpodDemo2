import 'package:dio/dio.dart';

import '../models/post_model.dart';
import 'post_remote_datasource.dart';

class PostRemoteDataSourceImpl
    implements PostRemoteDataSource {

  final Dio dio;

  PostRemoteDataSourceImpl(this.dio);

  @override
  Future<List<PostModel>> getPosts() async {

    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );

    final data = response.data as List;

    return data
        .map((e) => PostModel.fromJson(e))
        .toList();
  }
}