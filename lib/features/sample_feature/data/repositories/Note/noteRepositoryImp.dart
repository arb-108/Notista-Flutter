import 'package:notista/features/sample_feature/data/datasources/firebase/firbaseService.dart';
import 'package:notista/features/sample_feature/data/datasources/local/localHiveData.dart';
import 'package:notista/features/sample_feature/data/models/note/notemodel.dart';
import 'package:notista/features/sample_feature/domain/entities/note/notemodel.dart';
import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../datasources/firebase/FirebaseDatabase.dart';

class NoteRepositoryImp extends NoteRepository{
  final FirebaseDatabaseService firebaseDatabaseService;
  final LocalDataSourceHive localDataSourceHive;

  NoteRepositoryImp({required this.localDataSourceHive, required this.firebaseDatabaseService});
  @override
  Future<void> Addnote(Note note) async {
    print("In repo1 color---------"+note.color.toString());
    NoteModel noteModel=NoteModel.fromEntity(note);
    NoteModel newnote=noteModel.copyWith(sync: false);
    print("In repo2 color---------"+noteModel.color.toString());
    await localDataSourceHive.addNote(newnote);
  }

  @override
  Future<void> Deletenote(Note note) async {
    NoteModel noteModel=NoteModel.fromEntity(note);
    await localDataSourceHive.markNoteAsDeleted(noteModel.id);
  }

  @override
  Future<List<Note>> Getnotes(String userid) async{
    final resList=await localDataSourceHive.getAllNotes();
    // final resList=await firebaseDatabaseService.getallNotes(userid);
    print("Aya hai ab============================");
    return resList.map((noteModel)=>noteModel.toEntity()).toList();
  }

  @override
  Future<void> Updatenote(Note note) async {
    NoteModel noteModel=NoteModel.fromEntity(note);
    NoteModel newnote=noteModel.copyWith(sync: false);
    await localDataSourceHive.updateNote(newnote);
  }

  @override
  Future<void> syncFromRemote(String userID)async {
    final resList=await firebaseDatabaseService.getallNotes(userID);
    for(var item in resList){
      NoteModel newnote=item.copyWith(sync: true);
      await localDataSourceHive.addNote(newnote);
      print("note load==============================");
    }
  }

  @override
  Future<void> syncToRemote() async{
    final unsyncedNotes = await localDataSourceHive.getUnsyncedNotes();
    for (var note in unsyncedNotes) {
      await firebaseDatabaseService.addnote(note);
      NoteModel newnote=note.copyWith(sync: true);
      await localDataSourceHive.updateNote(newnote);
    }
    final deletedIds = await localDataSourceHive.getLocallyDeletedNoteIds();
    for (var id in deletedIds) {
      await firebaseDatabaseService.deletenote(id);
      await localDataSourceHive.permanentlyDeleteNote(id);
    }
  }

}