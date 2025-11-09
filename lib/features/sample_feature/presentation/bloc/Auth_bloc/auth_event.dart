import 'package:equatable/equatable.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';

class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoginRequest extends AuthEvent{
  final String email,password;
  LoginRequest({required this.email,required this.password});
  @override
  // TODO: implement props
  List<Object?> get props => [email,password];
}

class SignUpRequest extends AuthEvent{
  final String email,password,name;
  SignUpRequest({required this.name,required this.email,required this.password});
  @override
  // TODO: implement props
  List<Object?> get props => [email,password];
}

class Logout extends AuthEvent{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetuserEvent extends AuthEvent{

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

