import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:notista/core/errors/exceptions.dart';
import 'package:notista/features/sample_feature/data/models/Auth/User.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';

class AuthLocalDataSource{
  final FlutterSecureStorage flutterSecureStorage;

  AuthLocalDataSource(this.flutterSecureStorage);

  static const _key='user_data';

  Future<void> saveUser(AppUser? user)async{
    final jsonstring=jsonEncode(user!.toJson());
    await flutterSecureStorage.write(key: _key, value: jsonstring);
  }

  Future<AppUser?> getUser()async{
    final jsonstring=await flutterSecureStorage.read(key: _key);
    if(jsonstring==null){
      return null;
    }else{
      return AppUser.fromJson(jsonDecode(jsonstring));
    }
  }

  Future<void> clearUser() async {
    await flutterSecureStorage.delete(key: _key);
  }


}