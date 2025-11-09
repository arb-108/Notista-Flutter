import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/core/services/getit.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_state.dart';
import 'package:notista/features/sample_feature/presentation/pages/onboarding_pages/onboardingPage.dart';

import '../../../../../core/user/userCache.dart';
import '../../bloc/Auth_bloc/auth_bloc.dart';
import '../../bloc/note_bloc/note_bloc.dart';
import '../../bloc/splash_bloc/splash_event.dart';
import '../Auth_pages/loginScreen.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FlutterNativeSplash.remove();
    Future.delayed(Duration(seconds: 3), () {
      context.read<SplashBloc>().add(checkOnboardScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashLogin) {
            context.go(AppRoutes.loginScreen);
          } else if (state is SplashOnboarding) {
            context.go(AppRoutes.onboardingScreen);
          }else if(state is SplashNotes){
            context.read<NoteBloc>().add(GetallnotesEvent());
            UserCache().setUser(state.user);
            context.go(AppRoutes.notesScreen);
          }
        },
        child: Center(child: SizedBox(
          width: 250,
            child: Image.asset("assets/logo/main1.png"))),
      ),
    );
  }
}
