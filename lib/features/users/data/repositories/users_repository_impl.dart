import '/app/exports.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersRemoteDataSource remoteDataSource;

  UsersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Users>> getUsers() async {
    return await remoteDataSource.getUsers();
  }
}
