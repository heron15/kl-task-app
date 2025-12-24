import '/app/exports.dart';

abstract class UsersRepository {
  Future<List<Users>> getUsers();
}
