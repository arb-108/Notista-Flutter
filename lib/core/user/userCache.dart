import '../../features/sample_feature/domain/entities/auth/AppUser.dart';

class UserCache {
  static final UserCache _instance = UserCache._internal();

  factory UserCache() => _instance;

  UserCache._internal();

  AppUser? _currentUser;

  AppUser? get user => _currentUser;

  void setUser(AppUser user) {
    print("User set----------------");
    _currentUser = user;
  }

  void clear() {
    _currentUser = null;
  }
}
