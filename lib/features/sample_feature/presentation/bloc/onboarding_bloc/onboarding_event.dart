import 'package:equatable/equatable.dart';

class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class PageChangedEvent extends OnboardingEvent {
  final int page;

  PageChangedEvent(this.page);

  @override
  // TODO: implement props
  List<Object?> get props => [page];
}

class CompleteOnboardingEvent extends OnboardingEvent {}
