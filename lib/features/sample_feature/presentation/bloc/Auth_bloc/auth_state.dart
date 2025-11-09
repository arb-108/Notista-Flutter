import 'package:equatable/equatable.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/getuserUseCase.dart';

class AuthState extends Equatable {
  const AuthState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthLoading extends AuthState{
  @override
  List<Object> get props => [];
}

class AuthSuccess extends AuthState {
  final AppUser  user;
  AuthSuccess({required this.user});
  @override
  // TODO: implement props
  List<Object?> get props => [user];
}
class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
  @override
  List<Object> get props => [message];
}

class Userloaded extends AuthState{
  AppUser  user;
  Userloaded(this.user);
  @override
  // TODO: implement props
  List<Object?> get props => [user];
}
