import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService;

  UserRepository({ApiService? apiService}) 
      : _apiService = apiService ?? ApiService();

  Future<List<UserModel>> getUsers({int results = 20}) async {
    try {
      return await _apiService.fetchUsers(results: results);
    } catch (e) {
      rethrow;
    }
  }
}
