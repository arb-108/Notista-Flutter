import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart';
import 'package:notista/features/sample_feature/data/datasources/firebase/FirebaseDatabase.dart';
import 'package:notista/features/sample_feature/data/datasources/local/localHiveData.dart';
import 'package:notista/features/sample_feature/data/models/note/notemodel.dart';
import 'package:notista/features/sample_feature/data/repositories/Auth/authRepositoryImp.dart';
import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';
import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/getUserLocally.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/loginUsecase.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/logoutUsecase.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/signupUsecase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/AddnoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/DeleteNoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/GetAllNotesUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/SyncFromRemoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/SyncToRemoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/onboarding/IsboolBoardingUsecase.dart';
import 'package:notista/features/sample_feature/domain/usecases/onboarding/SetonboardingUsecase.dart';
import 'package:notista/features/sample_feature/presentation/bloc/note_bloc/note_bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/splash_bloc/splash_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/sample_feature/data/datasources/firebase/firbaseService.dart';
import '../../features/sample_feature/data/datasources/local/authLocalStorage.dart';
import '../../features/sample_feature/data/datasources/local/onboardingLocal.dart';
import '../../features/sample_feature/data/repositories/Note/noteRepositoryImp.dart';
import '../../features/sample_feature/domain/entities/note/notemodel.dart';
import '../../features/sample_feature/domain/repositories/onboarding/onboardingRepository.dart';
import 'package:get_it/get_it.dart';

import '../../features/sample_feature/presentation/bloc/Auth_bloc/auth_bloc.dart';

GetIt getit = GetIt.instance;

Future<void> setupLocator({required Box<NoteModel> noteBox, required Box<String> deleteBox}) async {
  final sharedPreferences = await SharedPreferences.getInstance();
  final firebaseAuthinstance = FirebaseAuth.instance;
  final secureStorage = FlutterSecureStorage();
  final firebaseFirestore = FirebaseFirestore.instance;

  getit.registerSingleton<SharedPreferences>(sharedPreferences);
  getit.registerSingleton<FirebaseAuth>(firebaseAuthinstance);
  getit.registerSingleton<FlutterSecureStorage>(secureStorage);
  getit.registerSingleton<FirebaseFirestore>(firebaseFirestore);

  getit.registerLazySingleton<OnBoardingRepository>(
    () => onboardingLocal(getit<SharedPreferences>()),
  );

  getit.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(getit<FlutterSecureStorage>()),
  );

  getit.registerLazySingleton<FirebaseService>(
    () => FirebaseService(getit<FirebaseAuth>()),
  );

  getit.registerLazySingleton<FirebaseDatabaseService>(
    () => FirebaseDatabaseService(getit<FirebaseFirestore>()),
  );
  
  getit.registerLazySingleton<LocalDataSourceHive>(
      ()=>LocalDataSourceHive(noteBox, deleteBox)
  );

  getit.registerSingletonAsync<AuthRepository>(
    () async => AuthRepsitoryImp(
      firebaseService: getit<FirebaseService>(),
      authLocalDataSource: getit<AuthLocalDataSource>(),
      firebaseDatabaseService: getit<FirebaseDatabaseService>(),
      localDataSourceHive:getit<LocalDataSourceHive>(),
    ),
  );
  getit.registerSingletonAsync<NoteRepository>(
    () async => NoteRepositoryImp(
      firebaseDatabaseService: getit<FirebaseDatabaseService>(),
      localDataSourceHive:getit<LocalDataSourceHive>(),
    ),
  );

  getit.registerLazySingleton(() => SetOnBoardingSave(getit()));
  getit.registerLazySingleton(() => Isboolboardingusecase(getit()));
  getit.registerLazySingleton(() => LoginUsecase(getit()));
  getit.registerLazySingleton(() => SignupUsecase(getit()));
  getit.registerLazySingleton(() => LogoutUsecase(getit()));
  getit.registerLazySingleton(() => GetUserLocallyUsecase(getit()));
  getit.registerLazySingleton(() => SyncToRemoteUseCase(getit()));
  getit.registerLazySingleton(() => SyncFromRemoteUseCase(getit()));
  getit.registerLazySingleton(() => AddNoteUseCase(getit()));
  getit.registerLazySingleton(() => DeleteNoteUseCase(getit()));
  getit.registerLazySingleton(() => GetAllNotesUseCase(getit()));

  getit.registerFactory<SplashBloc>(
    () => SplashBloc(
      isboolboardingusecase: getit<Isboolboardingusecase>(),
      getUserLocallyUsecase: getit<GetUserLocallyUsecase>(),
    ),
  );
  getit.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUsecase: getit<LoginUsecase>(),
      signupUsecse: getit<SignupUsecase>(),
      logoutUsecase: getit<LogoutUsecase>(),
      getUserLocallyUsecase: getit<GetUserLocallyUsecase>(),
    ),
  );
  getit.registerFactory<NoteBloc>(
    () => NoteBloc(
      addNoteUseCase: getit<AddNoteUseCase>(),
      deleteNoteUseCase: getit<DeleteNoteUseCase>(),
      getAllNotesUseCase: getit<GetAllNotesUseCase>(),
      getUserLocallyUsecase: getit<GetUserLocallyUsecase>(),
      syncFromRemoteUseCase: getit<SyncFromRemoteUseCase>(),
      syncToRemoteUseCase: getit<SyncToRemoteUseCase>(),
    ),
  );
}
