import 'dart:async';

import 'package:dio/dio.dart';

import '../models/user_model.dart';
import 'user_remote_datasource.dart';

class UserRemoteDataSourceImpl
    implements UserRemoteDataSource {

  final Dio dio;

  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<List<UserModel>> getUsers() async {

    print(
      '==============================',
    );

    print('CONSUMIENDO API...');

    print(
      'https://jsonplaceholder.typicode.com/users',
    );

    print(
      '==============================',
    );

    // Delay artificial
    await Future.delayed(
      const Duration(seconds: 2),
    );

    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/users',
    );

    print('API RESPONDIO CORRECTAMENTE');

    final data = response.data as List;

    return data
        .map(
          (e) => UserModel.fromJson(e),
        )
        .toList();
  }
}