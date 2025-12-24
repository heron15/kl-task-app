import '/app/exports.dart';

class UserDetailsScreenProvider extends ChangeNotifier {
  Users? _selectedUser;

  Users? get selectedUser => _selectedUser;

  void setUser(Users user) {
    _selectedUser = user;
    notifyListeners();
  }

  void clearUser() {
    _selectedUser = null;
    notifyListeners();
  }
}
