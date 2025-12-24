import '/app/exports.dart';

class UsersListScreen extends StatefulWidget {
  static const String routeName = '/user-list';
  const UsersListScreen({super.key});

  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UsersListScreenProvider>().fetchUsers();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        context.read<UsersListScreenProvider>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _usersListScreenAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            _body(),
          ],
        ),
      ),
    );
  }

  AppBar _usersListScreenAppBar() {
    return AppBar(
      title: const Text('Users'),
      elevation: 0,
      actions: [
        Selector<ThemeProvider, bool>(
          selector: (_, provider) => provider.isDarkMode,
          builder: (context, isDarkMode, child) {
            return IconButton(
              icon: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
              onPressed: () {
                context.read<ThemeProvider>().toggleTheme();
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.all(16.w),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          context.read<UsersListScreenProvider>().searchUsers(value);
        },
        decoration: InputDecoration(
          hintText: 'Search users...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Selector<UsersListScreenProvider, String>(
            selector: (_, provider) => provider.searchQuery,
            builder: (context, searchQuery, child) {
              if (searchQuery.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  context.read<UsersListScreenProvider>().searchUsers('');
                },
              );
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          filled: true,
          fillColor: Theme.of(context).brightness == Brightness.dark ? Colors.grey[800] : Colors.grey[100],
        ),
      ),
    );
  }

  Widget _body() {
    return Expanded(
      child: Selector<UsersListScreenProvider, bool>(
        selector: (_, provider) => provider.isLoading,
        builder: (context, isLoading, child) {
          if (isLoading) {
            return const Center(
              child: SpinKitLoading(
                type: SpinKitType.fadingCircle,
              ),
            );
          }

          return Selector<UsersListScreenProvider, String?>(
            selector: (_, provider) => provider.errorMessage,
            builder: (context, errorMessage, child) {
              if (errorMessage != null) {
                return ErrorState(message: errorMessage);
              }

              return Selector<UsersListScreenProvider, bool>(
                selector: (_, provider) => provider.hasUsers,
                builder: (context, hasUsers, child) {
                  if (!hasUsers) {
                    return const EmptyState();
                  }

                  return _usersList();
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _usersList() {
    return Selector<UsersListScreenProvider, List<Users>>(
      selector: (_, provider) => provider.displayedUsers,
      builder: (context, users, child) {
        if (users.isEmpty) {
          return const NoResultsState();
        }

        return RefreshIndicator(
          onRefresh: () => context.read<UsersListScreenProvider>().refresh(),
          child: ListView.builder(
            controller: _scrollController,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            itemCount: users.length + 1,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              if (index == users.length) {
                return Selector<UsersListScreenProvider, bool>(
                  selector: (_, provider) => provider.hasMore,
                  builder: (context, hasMore, child) {
                    if (hasMore) {
                      return Padding(
                        padding: EdgeInsets.all(16.h),
                        child: const Center(
                          child: SpinKitLoading(
                            type: SpinKitType.threeBounce,
                            size: 30,
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                );
              }

              return UsersListItem(user: users[index]);
            },
          ),
        );
      },
    );
  }
}
