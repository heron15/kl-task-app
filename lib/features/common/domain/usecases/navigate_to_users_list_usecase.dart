import '/app/exports.dart';

class NavigateToUsersListUsecase {
  void execute(BuildContext context) {
    if (context.mounted) {
      context.pushReplacementNamed(UsersListScreen.routeName);
    }
  }
}
