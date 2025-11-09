
import 'package:bloc/bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_event.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_state.dart';

import '../../../domain/usecases/auth/getUserLocally.dart';
import '../../../domain/usecases/onboarding/IsboolBoardingUsecase.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final Isboolboardingusecase isboolboardingusecase;
  final GetUserLocallyUsecase getUserLocallyUsecase;
  SplashBloc({required this.isboolboardingusecase,required this.getUserLocallyUsecase}) : super(SplashInitial()) {
    on<checkOnboardScreen>((event, emit) async {
     emit(Splashloading());
     final check= await isboolboardingusecase.call();

     if(check){
       final checkUser=await getUserLocallyUsecase.call();
       if(checkUser==null){
          emit(SplashLogin());
       }else{
         emit(SplashNotes(user: checkUser));
       }
     }else{
       emit(SplashOnboarding());
     }

    });
  }
}
