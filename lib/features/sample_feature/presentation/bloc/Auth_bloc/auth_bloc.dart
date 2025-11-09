import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/loginUsecase.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/signupUsecase.dart';

import '../../../domain/usecases/auth/getUserLocally.dart';
import '../../../domain/usecases/auth/logoutUsecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final SignupUsecase signupUsecse;
  final LogoutUsecase logoutUsecase;

  final GetUserLocallyUsecase getUserLocallyUsecase;
  AuthBloc({required this.getUserLocallyUsecase,required this.loginUsecase,required this.signupUsecse,required this.logoutUsecase}) : super(AuthInitial()) {
    on<LoginRequest>(_loginRequest);
    on<SignUpRequest>(_signupRequest);
    on<Logout>(_logoutUser);
    on<GetuserEvent>(_getuser);
  }

  Future<void> _getuser(GetuserEvent event,Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final user=await getUserLocallyUsecase.call();
    if(user==null){
      emit(AuthFailure("Unauthorized User"));
      return;
    }
    emit(Userloaded(user));
  }

  Future<void> _loginRequest(LoginRequest event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(Duration(seconds: 2));
    try{
      final user=await loginUsecase.call(event.email, event.password);
      if (user == null) {
        emit(AuthFailure('Login failed: User Missing.'));
        return;
      }
      emit(AuthSuccess(user: user));
    }catch(e){
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _signupRequest(SignUpRequest event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(Duration(seconds: 2));

    print("2 step name:"+event.name+"----------------------------");
    try{
      final user=await signupUsecse.call(event.name,event.email, event.password);
      if (user == null) {
        emit(AuthFailure('Login failed: User Missing.'));
        return;
      }
      emit(AuthSuccess(user: user));

    }catch(e){
      emit(AuthFailure(e.toString()));
    }
  }
  Future<void> _logoutUser(Logout event,Emitter<AuthState> emit)async {
    try{
      await logoutUsecase.call();
      emit(AuthSuccess(user:AppUser(uid: "", email: "", name: "")));
  }catch(e){
      emit(AuthFailure("Not Logout"));
  }
}
}
