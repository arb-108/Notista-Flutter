import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';

abstract class AuthRepository{
  Future<AppUser?> LoginUser(String email,String password);
  Future<AppUser?> SignupUser(String name,String email,String password);
  Future<void> logoutUser();
  Future<AppUser?> getCurrentUser();
  Future<void> saveUserLocally(AppUser user);
  Future<AppUser?> getUserLocally();
}