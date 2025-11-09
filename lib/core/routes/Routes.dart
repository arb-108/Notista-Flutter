import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/features/sample_feature/presentation/bloc/note_bloc/note_bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_bloc.dart';
import 'package:notista/features/sample_feature/presentation/pages/Auth_pages/loginScreen.dart';
import 'package:notista/features/sample_feature/presentation/pages/Auth_pages/signupScreen.dart';
import 'package:notista/features/sample_feature/presentation/pages/Notes/notes.dart';
import 'package:notista/features/sample_feature/presentation/pages/onboarding_pages/onboardingPage.dart';
import 'package:notista/features/sample_feature/presentation/pages/splash_pages/splashScreen.dart';

import '../../features/sample_feature/domain/entities/auth/AppUser.dart';
import '../../features/sample_feature/presentation/bloc/Auth_bloc/auth_bloc.dart';
import '../../features/sample_feature/presentation/pages/Notes/notepadScreen.dart';
import '../services/getit.dart';
import 'AppRoutes.dart';

final GoRouter routes = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        builder: (context, state) =>
            BlocProvider(
              create: (context) => getit<SplashBloc>(),
              child: splashScreen(),
            ),
      ),
      GoRoute(
        path: AppRoutes.loginScreen,
        builder: (context, state) =>
            BlocProvider(
              create: (_) => getit<AuthBloc>(),
              child: loginScreen(),
            ),
      ),
      GoRoute(
        path: AppRoutes.signupScreen,
        builder: (context, state) =>
            BlocProvider(
              create: (context) => getit<AuthBloc>(),
              child: signupScreen(),
            ),
      ),
      GoRoute(
        path: AppRoutes.onboardingScreen,
        builder: (context, state) => OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.notePadScreen,
        builder: (context, state){
          final extras = state.extra as Map<String, dynamic>?;

          final item = extras?['item'];
          final readonly = extras?['readonly'] ?? true;
          return NotePadScreen(
            item:item,
            readonly:readonly,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.notesScreen,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => getit<AuthBloc>(),
              ),
            ],
            child: notesScreen(),
          );
        }
      ),
    ]);