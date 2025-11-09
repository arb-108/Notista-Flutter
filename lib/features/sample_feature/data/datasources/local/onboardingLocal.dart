import 'package:notista/features/sample_feature/domain/repositories/onboarding/onboardingRepository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class onboardingLocal extends OnBoardingRepository{
  SharedPreferences sharedPreferences;
  onboardingLocal(this.sharedPreferences);

  static const _key = 'onboarding_seen';

  @override
  Future<void> setonboardingSave() async {
    // print("Set Karne aya hai");
    await sharedPreferences.setBool(_key, true);
  }

  @override
  Future<bool> isBoardingBool() async {
    // TODO: implement isBoardingBool
    // print("poochne aya hai");
    return await sharedPreferences.getBool(_key) ?? false;
  }


}