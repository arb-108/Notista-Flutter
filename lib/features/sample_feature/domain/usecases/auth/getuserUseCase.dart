import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

class getUserUsecase{
  AuthRepository authRepository;

  getUserUsecase(this.authRepository);

  Future<void> call()=>authRepository.getCurrentUser();

}