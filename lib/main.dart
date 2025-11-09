import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notista/features/sample_feature/data/models/note/notemodel.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/getuserUseCase.dart';
import 'package:notista/features/sample_feature/presentation/bloc/note_bloc/note_bloc.dart';
import 'package:notista/features/sample_feature/presentation/pages/splash_pages/splashScreen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/routes/Routes.dart';
import 'core/services/getit.dart';
import 'features/sample_feature/domain/entities/note/notemodel.dart';
import 'features/sample_feature/presentation/bloc/onboarding_bloc/onboarding_bloc.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  FlutterNativeSplash.remove();
  await Hive.initFlutter();

  Hive.registerAdapter(NoteModelAdapter());

  final notebox=await Hive.openBox<NoteModel>('notesBox');
  final deletebox=await Hive.openBox<String>('deleted_notes');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await setupLocator(noteBox: notebox,deleteBox: deletebox);
  await getit.allReady();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=>OnboardingBloc(getit())),
        BlocProvider(create: (_)=>getit<NoteBloc>())
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          FlutterQuillLocalizations.delegate,
        ],
        theme: ThemeData(
          fontFamily: 'Poppins',
          // This is the theme of your application.
          //
          // TRY THIS: Try running your application with "flutter run". You'll see
          // the application has a purple toolbar. Then, without quitting the app,
          // try changing the seedColor in the colorScheme below to Colors.green
          // and then invoke "hot reload" (save your changes or press the "hot
          // reload" button in a Flutter-supported IDE, or press "r" if you used
          // the command line to start the app).
          //
          // Notice that the counter didn't reset back to zero; the application
          // state is not lost during the reload. To reset the state, use hot
          // restart instead.
          //
          // This works for code too, not just values: Most code changes can be
          // tested with just a hot reload.
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routerConfig: routes,
      ),
    );
  }
}
