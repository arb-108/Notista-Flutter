import 'package:hive/hive.dart';

import '../../models/note/notemodel.dart';

class LocalDataSourceHive {
  final Box<NoteModel> noteBox;
  final Box<String> deleteBox;

  LocalDataSourceHive(this.noteBox,this.deleteBox);

  Future<void> addNote(NoteModel note) async {
    await noteBox.put(note.id, note);
  }

  Future<List<NoteModel>> getAllNotes() async {
    return noteBox.values.toList();
  }

  Future<void> deleteNote(String id) async {
    await noteBox.delete(id);
  }

  Future<void> updateNote(NoteModel note) async {
    await noteBox.put(note.id, note);
  }

  Future<NoteModel?> getNoteById(String id) async {
    return noteBox.get(id);
  }

  Future<List<NoteModel>> getUnsyncedNotes() async {
    return noteBox.values.where((note) => !note.sync).toList();
  }

  Future<void> markNoteAsDeleted(String id) async {
    // final deletedIdsBox = await Hive.openBox<String>('deleted_notes');
    await deleteBox.put(id, id);
    await noteBox.delete(id);
  }

  Future<List<String>> getLocallyDeletedNoteIds() async {
    // final deletedIdsBox = await Hive.openBox<String>('deleted_notes');
    return deleteBox.values.toList();
  }

  Future<void> permanentlyDeleteNote(String id) async {
    // final deletedIdsBox = await Hive.openBox<String>('deleted_notes');
    await deleteBox.delete(id);
  }
  Future<void> clearAllData() async {
    await noteBox.clear();
    await deleteBox.clear();
  }

}
