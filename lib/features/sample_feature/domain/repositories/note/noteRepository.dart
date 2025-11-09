import '../../entities/note/notemodel.dart';

abstract class NoteRepository{
  Future<void> Addnote(Note note);
  Future<void> Deletenote(Note note);
  Future<void> Updatenote(Note note);
  Future<List<Note>> Getnotes(String userID);
  Future<void> syncFromRemote(String userID);
  Future<void> syncToRemote();
}