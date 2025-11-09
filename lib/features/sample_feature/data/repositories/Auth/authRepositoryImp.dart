import 'package:notista/features/sample_feature/data/datasources/local/authLocalStorage.dart';
import 'package:notista/features/sample_feature/data/models/Auth/User.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/repositories/auth/authRepository.dart';

import '../../datasources/firebase/FirebaseDatabase.dart';
import '../../datasources/firebase/firbaseService.dart';
import '../../datasources/local/localHiveData.dart';

class AuthRepsitoryImp extends AuthRepository{
  final FirebaseService firebaseService;
  final AuthLocalDataSource authLocalDataSource;
  final FirebaseDatabaseService firebaseDatabaseService;

  final LocalDataSourceHive localDataSourceHive;

  AuthRepsitoryImp({required this.localDataSourceHive,required this.firebaseService, required this.authLocalDataSource,required this.firebaseDatabaseService});
  @override
  Future<AppUser?> LoginUser(String email, String password) async {
    final user=await  firebaseService.login(email, password);
    print("====================ALI HAIDER 1============");
    print("===================="+user.toString()+"1============");
    if(user!=null){
      final nameuser=await firebaseDatabaseService.getUserFireStore(user);
      print("5 login step name:"+nameuser.name+"----------------------------");

      await saveUserLocally(nameuser);
      return nameuser;
    }
    return user;
  }

  @override
  Future<AppUser?> SignupUser(String name,String email, String password) async {
    print("3 step repo name:"+name+"----------------------------");

    final user=await firebaseService.signup(name,email, password);
    if(user!=null){
      final usermodel=UserModel.fromEntity(user);
      print("4 step final store name:"+usermodel.name+"----------------------------");
      await firebaseDatabaseService.storeUserFireStore(usermodel);
    }
    return user;
  }

  // @override
  // Stream<AppUser> authStateChanges() {
  //   // TODO: implement authStateChanges
  //   throw UnimplementedError();
  // }

  @override
  Future<AppUser?> getCurrentUser() async {
    final user= await firebaseService.currentUser;
    if(user!=null){
      return await firebaseDatabaseService.getUserFireStore(user);
    }
    return user;
  }

  @override
  Future<void> logoutUser() async {
    await firebaseService.signOut();
    await authLocalDataSource.clearUser();
    await localDataSourceHive.clearAllData();
  }

  @override
  Future<AppUser?> getUserLocally() async {
    return await authLocalDataSource.getUser();

  }

  @override
  Future<void> saveUserLocally(AppUser? user) async {
    await  authLocalDataSource.saveUser(user);
  }
  
}