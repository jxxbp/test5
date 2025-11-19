import 'package:flutter/material.dart';
import 'package:test5/models/user.dart';
import 'package:test5/services/api.dart';
import 'package:test5/services/cache.dart';

enum LoadingState { idle, loading, loaded, error }

class UserProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final Cache _cacheService = Cache();

  List<User> _users = [];
  List<User> _filteredUsers = [];
  LoadingState _state = LoadingState.idle;
  String? _errorMessage;
  String _searchQuery = '';

  List<User> get users =>
      _filteredUsers.isEmpty && _searchQuery.isEmpty ? _users : _filteredUsers;
  LoadingState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == LoadingState.loading;
  bool get hasError => _state == LoadingState.error;
  bool get isEmpty => _users.isEmpty && _state == LoadingState.loaded;

  Future<void> fetchUsers({bool forceRefresh = false}) async {
    _state = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      if (!forceRefresh) {
        final cachedUsers = await _cacheService.getCachedUsers();
        if (cachedUsers != null && cachedUsers.isNotEmpty) {
          _users = cachedUsers;
          _filteredUsers = cachedUsers;
          _state = LoadingState.loaded;
          notifyListeners();
        }
      }

      final users = await _apiService.fetchUsers();
      _users = users;
      _filteredUsers = users;
      _state = LoadingState.loaded;

      await _cacheService.cacheUsers(users);

      if (_searchQuery.isNotEmpty) {
        _filterUsers(_searchQuery);
      }

      notifyListeners();
    } catch (e) {
      _state = LoadingState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  void searchUsers(String query) {
    _searchQuery = query;
    _filterUsers(query);
    notifyListeners();
  }

  void _filterUsers(String query) {
    if (query.isEmpty) {
      _filteredUsers = _users;
    } else {
      _filteredUsers =
          _users.where((user) {
            final nameLower = user.name.toLowerCase();
            final emailLower = user.email.toLowerCase();
            final usernameLower = user.username.toLowerCase();
            final queryLower = query.toLowerCase();

            return nameLower.contains(queryLower) ||
                emailLower.contains(queryLower) ||
                usernameLower.contains(queryLower);
          }).toList();
    }
  }

  void clearError() {
    _errorMessage = null;
    _state = LoadingState.idle;
    notifyListeners();
  }
}
