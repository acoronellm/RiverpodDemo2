import 'package:hive_flutter/hive_flutter.dart';

import '../models/user_model.dart';
import 'user_local_datasource.dart';

class UserLocalDataSourceImpl
    implements UserLocalDataSource {

  final Box box;

  UserLocalDataSourceImpl(this.box);

  @override
  Future<void> cacheUsers(
    List<UserModel> users,
  ) async {

    final data = users
        .map((e) => e.toJson())
        .toList();

    await box.put(
      'users_cache',
      data,
    );
  }

  @override
  Future<List<UserModel>> getCachedUsers() async {

    final data = box.get(
      'users_cache',
    );

    if (data == null) {
      return [];
    }

    return (data as List)
        .map(
          (e) => UserModel.fromJson(
            Map<String, dynamic>.from(e),
          ),
        )
        .toList();
  }
}