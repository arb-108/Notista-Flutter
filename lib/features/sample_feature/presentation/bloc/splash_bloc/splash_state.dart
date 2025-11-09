import 'package:equatable/equatable.dart';

import '../../../domain/entities/auth/AppUser.dart';

class SplashState extends Equatable {
  const SplashState();

  @override
  // TODO: implement props
  List<Object?> get props =>[];
}
class SplashInitial extends SplashState {}
class Splashloading extends SplashState {}
class SplashLogin extends SplashState {}
class SplashNotes extends SplashState {
  final AppUser  user;
  SplashNotes({required this.user});
  @override
  // TODO: implement props
  List<Object?> get props => [user];
}
class SplashOnboarding extends SplashState {}
