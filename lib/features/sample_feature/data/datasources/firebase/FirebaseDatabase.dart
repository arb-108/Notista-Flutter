import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:notista/core/errors/exceptions.dart';
import 'package:notista/features/sample_feature/data/models/Auth/User.dart';
import 'package:notista/features/sample_feature/data/models/note/notemodel.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';

import '../../../../../core/errors/firebase_exceptions.dart';
import '../../../../../core/errors/format_exceptions.dart';
import '../../../../../core/errors/platform_exceptions.dart';

class FirebaseDatabaseService {
  final FirebaseFirestore _firestore;

  FirebaseDatabaseService(this._firestore);

  Future<void> addnote(NoteModel note) async {
    print("In firestore color---------" + note.color.toString());
    final noteMap = note.toJson();

    try {
      await _firestore
          .collection("notes")
          .doc(note.id ?? _firestore.collection('notes').doc().id)
          .set(noteMap);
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

  Future<void> deletenote(String? noteid) async {
    if (noteid == null) {
      throw MyExceptions('Note ID is required for Deleting.');
    }
    try {
      await _firestore.collection("notes").doc(noteid).delete();
    } on FirebaseException catch (e) {
      throw MyFirebaseException(e.code);
    } on FormatException catch (_) {
      throw const MyFormatException();
    } on PlatformException catch (e) {
      throw MyPlatformException(e.code);
    } catch (e) {
      throw MyExceptions();
    }
  }

  Future<void> updatenote(NoteModel note) async {
    if (note.id == null) {
      throw MyExceptions('Note ID is required for updating.');
    }
    final noteMap = note.toJson();
    try {
      await _firestore.collection("notes").doc(note.id).update(noteMap);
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

  Future<List<NoteModel>> getallNotes(String userid) async {
    List<NoteModel> list = [];
    try {
      final quickSnapshot = await _firestore
          .collection("notes")
          .where("userId", isEqualTo: userid)
          .get();
      for (var doc in quickSnapshot.docs) {
        list.add(NoteModel.fromJson(doc.data()));
      }
      return list;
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

  Future<void> storeUserFireStore(UserModel user) async {
    final usermap = user.toJson();
    try {
      final quickSnapshot = await _firestore
          .collection("users")
          .doc(user.uid ?? _firestore.collection('notes').doc().id)
          .set(usermap);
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

  Future<UserModel> getUserFireStore(UserModel user) async {
    try {
      final querySnapshot = await _firestore
          .collection("users")
          .where("uid", isEqualTo: user.uid)
          .get();

      if (querySnapshot.docs.isEmpty) {
        throw 'User not found in Firestore';
      }

      final docData = querySnapshot.docs.first.data();
      return UserModel.fromJson(docData);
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
}
