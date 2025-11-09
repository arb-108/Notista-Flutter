import 'package:equatable/equatable.dart';

class OnboardingState extends Equatable {
  final int currentPage;
  final bool completed;

  OnboardingState({required this.currentPage, this.completed = false});

  OnboardingState copyWith({int? currentPage, bool? completed}) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      completed: completed ?? this.completed,
    );
  }
  @override
  // TODO: implement props
  List<Object?> get props =>[currentPage,completed];
}

