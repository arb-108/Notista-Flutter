import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

class LoginUsecase{
  AuthRepository authRepository;

  LoginUsecase(this.authRepository);

  Future<AppUser?> call(email,password)=>authRepository.LoginUser(email, password);

}