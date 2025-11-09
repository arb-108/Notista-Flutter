
import '../../../domain/entities/auth/AppUser.dart';

class UserModel extends AppUser {
  UserModel({
    required super.uid,
    required super.email,
    required super.name,
  });

  factory UserModel.fromEntity(AppUser entity) {
    return UserModel(
      uid: entity.uid,
      email: entity.email,
      name: entity.name,
    );
  }

  AppUser toEntity() {
    return AppUser(
      uid: uid,
      email: email,
      name: name,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
    };
  }

  // CopyWith
  UserModel copyWith({
    String? uid,
    String? email,
    String? name,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }
}
