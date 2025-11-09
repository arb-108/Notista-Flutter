import 'package:notista/features/sample_feature/domain/repositories/onboarding/onboardingRepository.dart';

class SetOnBoardingSave{
  OnBoardingRepository onBoardingRepository;
  SetOnBoardingSave(this.onBoardingRepository);
  
  Future<void> call()=>onBoardingRepository.setonboardingSave();
}