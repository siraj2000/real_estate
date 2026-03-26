import '../models/user_model.dart';
import 'mock_data_service.dart';

class AuthService {
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return MockDataService.currentUser;
  }
}
