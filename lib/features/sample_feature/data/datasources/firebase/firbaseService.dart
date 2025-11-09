import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:notista/core/errors/exports.dart';
import 'package:notista/features/sample_feature/data/models/Auth/User.dart';
import '../../../../../core/errors/firebase_exceptions.dart';
import '../../../domain/entities/auth/AppUser.dart';

class FirebaseService{

  final FirebaseAuth _firebaseAuth;

  FirebaseService(this._firebaseAuth);

  UserModel? _mapFirebaseUserToAppUser(User? user,String? name) {
    if (user == null) return null;
    print("2 step display name:"+user.displayName.toString()+"----------------------------");

    return UserModel(
      uid: user.uid,
      email: user.email??'abc@gmail.com',
      name: name??'Guest',
    );
  }

  UserModel? get currentUser => _mapFirebaseUserToAppUser(_firebaseAuth.currentUser,'Guest');

  Future<UserModel?> login(String email, String password)async{
    try {
      UserCredential userCredential=await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      print("---------------"+userCredential.user.toString()+"------------------------");
      return _mapFirebaseUserToAppUser(userCredential.user,'Guest');
     }
    // on FirebaseAuthException catch (e) {
    //   throw MyFirebaseAuthException(e.code).message;
    // } on FirebaseException catch (e) {
    //   print("---------------"+e.toString()+"------------------------");
    //   throw MyFirebaseException(e.code).message;
    // } on FormatException catch (_) {
    //   throw const MyFormatException().message;
    // } on PlatformException catch (e) {
    //   throw MyPlatformException(e.code).message;
    // }
      catch (e) {
      print("================"+e.toString()+"=================");
      throw 'Something went wrong. Please try again';
    }
  }

  Future<UserModel?> signup(String name,String email, String password)async{
    try {
      UserCredential userCredential=await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      await userCredential.user!.updateDisplayName(name);
      await userCredential.user!.reload();

      return _mapFirebaseUserToAppUser(userCredential.user,name);
    }on FirebaseAuthException catch (e) {
      throw MyFirebaseAuthException(e.code);
    } on FirebaseException catch (e) {
      throw MyFirebaseException(e.code);
    } on FormatException catch (_) {
      throw const MyFormatException();
    } on PlatformException catch (e) {
      throw MyPlatformException(e.code);
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }


}