import '/app/exports.dart';

class UsersListScreenProvider extends ChangeNotifier {
  final GetUsersUsecase getUsersUsecase;

  UsersListScreenProvider({required this.getUsersUsecase});

  List<Users> _allUsers = [];
  List<Users> _filteredUsers = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  int _currentPage = 1;
  final int _itemsPerPage = 10;

  List<Users> get displayedUsers {
    final endIndex = _currentPage * _itemsPerPage;
    return _filteredUsers.take(endIndex).toList();
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get hasMore => displayedUsers.length < _filteredUsers.length;
  bool get hasUsers => _allUsers.isNotEmpty;

  Future<void> fetchUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allUsers = await getUsersUsecase.execute();
      _filteredUsers = _allUsers;
      _currentPage = 1;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load users. Please try again.';
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchUsers(String query) {
    _searchQuery = query;
    _currentPage = 1;

    if (query.isEmpty) {
      _filteredUsers = _allUsers;
    } else {
      _filteredUsers = _allUsers.where((user) {
        final nameLower = user.name?.toLowerCase() ?? '';
        final emailLower = user.email?.toLowerCase() ?? '';
        final companyLower = user.company?.name?.toLowerCase() ?? '';
        final queryLower = query.toLowerCase();

        return nameLower.contains(queryLower) || emailLower.contains(queryLower) || companyLower.contains(queryLower);
      }).toList();
    }

    notifyListeners();
  }

  void loadMore() {
    if (hasMore) {
      _currentPage++;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchUsers();
  }
}
