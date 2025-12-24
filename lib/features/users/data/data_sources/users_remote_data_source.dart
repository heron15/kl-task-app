import '/app/exports.dart';

class UsersRemoteDataSource {
  final NetworkExecutor networkExecutor;

  UsersRemoteDataSource({required this.networkExecutor});

  Future<List<Users>> getUsers() async {
    final response = await networkExecutor.getRequest(
      RequestModel(path: Configurations.getUsers),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data as List<dynamic>;
      return data.map((json) => Users.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
