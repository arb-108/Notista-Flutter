import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

class SignupUsecase{
  AuthRepository authRepository;

  SignupUsecase(this.authRepository);

  Future<AppUser?> call(name,email,password)=>authRepository.SignupUser(name,email, password);

}