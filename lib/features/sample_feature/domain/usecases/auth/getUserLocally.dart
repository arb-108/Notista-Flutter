import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

class GetUserLocallyUsecase{
  AuthRepository authRepository;

  GetUserLocallyUsecase(this.authRepository);

  Future<AppUser?> call()=>authRepository.getUserLocally();

}