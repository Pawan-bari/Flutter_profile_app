import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/repo/repo.dart';

enum UserState {
  initial,
  loading,
  loaded,
  error,
}

class UserProvider extends ChangeNotifier {
  final UserRepository _repository = UserRepository();
  
  List<UserModel> _users = [];
  List<UserModel> _filteredUsers = [];
  UserState _state = UserState.initial;
  String _errorMessage = '';
  String? _selectedCountry;
  Set<String> _countries = {};

  // Getters
  List<UserModel> get users => _filteredUsers.isEmpty ? _users : _filteredUsers;
  UserState get state => _state;
  String get errorMessage => _errorMessage;
  String? get selectedCountry => _selectedCountry;
  Set<String> get countries => _countries;

  // Fetch users from API
  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _repository.getUsers(results: 20);
      _extractCountries();
      _state = UserState.loaded;
    } catch (e) {
      _state = UserState.error;
      _errorMessage = e.toString();
    }
    
    notifyListeners();
  }

  // Extract unique countries from users
  void _extractCountries() {
    _countries = _users.map((user) => user.location.country).toSet();
  }

  // Toggle like status
  void toggleLike(UserModel user) {
    final index = _users.indexWhere(
      (u) => u.email == user.email,
    );
    
    if (index != -1) {
      _users[index].isLiked = !_users[index].isLiked;
      
      // Update filtered list if active
      if (_filteredUsers.isNotEmpty) {
        final filteredIndex = _filteredUsers.indexWhere(
          (u) => u.email == user.email,
        );
        if (filteredIndex != -1) {
          _filteredUsers[filteredIndex].isLiked = _users[index].isLiked;
        }
      }
      
      notifyListeners();
    }
  }

  // Filter by country
  void filterByCountry(String? country) {
    _selectedCountry = country;
    
    if (country == null || country.isEmpty) {
      _filteredUsers = [];
    } else {
      _filteredUsers = _users
          .where((user) => user.location.country == country)
          .toList();
    }
    
    notifyListeners();
  }

  // Refresh data
  Future<void> refresh() async {
    await fetchUsers();
  }

  // Get user by email (unique identifier)
  UserModel? getUserByEmail(String email) {
    try {
      return _users.firstWhere((user) => user.email == email);
    } catch (e) {
      return null;
    }
  }
}
