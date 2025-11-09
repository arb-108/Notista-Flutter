import 'package:bloc/bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/onboarding_bloc/onboarding_state.dart';

import '../../../domain/usecases/onboarding/SetonboardingUsecase.dart';
import 'onboarding_event.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final SetOnBoardingSave setOnBoardingSave;
  OnboardingBloc(this.setOnBoardingSave) : super(OnboardingState(currentPage: 0)) {
    on<PageChangedEvent>(_changepage);
    on<CompleteOnboardingEvent>(_completePage);
  }
  void _changepage(PageChangedEvent event,Emitter<OnboardingState> emit){
    emit(state.copyWith(currentPage: event.page));
  }
  Future<void> _completePage(CompleteOnboardingEvent event,Emitter<OnboardingState> emit) async {
    await  setOnBoardingSave.call();
    emit(state.copyWith(completed: true));


  }
}
