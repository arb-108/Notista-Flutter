import 'package:notista/features/sample_feature/domain/repositories/onboarding/onboardingRepository.dart';

class Isboolboardingusecase{
  OnBoardingRepository onBoardingRepository;
  Isboolboardingusecase(this.onBoardingRepository);

  Future<bool> call()=>onBoardingRepository.isBoardingBool();
}