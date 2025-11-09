import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

class LogoutUsecase{
  AuthRepository authRepository;

  LogoutUsecase(this.authRepository);

  Future<void> call()=>authRepository.logoutUser();

}