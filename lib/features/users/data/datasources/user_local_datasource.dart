import '../models/user_model.dart';

abstract class UserLocalDataSource {

  Future<void> cacheUsers(
    List<UserModel> users,
  );

  Future<List<UserModel>> getCachedUsers();
}