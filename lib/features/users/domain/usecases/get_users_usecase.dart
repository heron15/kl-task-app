import '/app/exports.dart';

class GetUsersUsecase {
  final UsersRepository repository;

  GetUsersUsecase({required this.repository});

  Future<List<Users>> execute() async {
    return await repository.getUsers();
  }
}
