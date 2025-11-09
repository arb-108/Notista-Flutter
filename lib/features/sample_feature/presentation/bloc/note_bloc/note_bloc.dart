import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/domain/usecases/auth/getUserLocally.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/AddnoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/DeleteNoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/GetAllNotesUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/SyncFromRemoteUseCase.dart';
import 'package:notista/features/sample_feature/domain/usecases/notes/SyncToRemoteUseCase.dart';

import '../../../domain/entities/note/notemodel.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetUserLocallyUsecase getUserLocallyUsecase;
  final AddNoteUseCase addNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;
  final GetAllNotesUseCase getAllNotesUseCase;
  final SyncFromRemoteUseCase syncFromRemoteUseCase;
  final SyncToRemoteUseCase syncToRemoteUseCase;
  NoteBloc({required this.syncFromRemoteUseCase,required this.syncToRemoteUseCase,required this.getUserLocallyUsecase,required this.addNoteUseCase,required this.deleteNoteUseCase,required this.getAllNotesUseCase}) : super(NoteInitial()) {
    on<AddnoteEvent>(_addnote);
    on<DeletenoteEvent>(_deleteNote);
    on<GetallnotesEvent>(_getAllNote);
    on<syncFromRemoteEvent>(_syncFromRemote);
    on<syncToRemoteEvent>( _synctoRemote);
    on<PinNoteEvent>(_pinnote);
    on<searchfromlist>(_searchtitle);
  }
  Future<void> _synctoRemote(syncToRemoteEvent event,Emitter<NoteState> emit) async {
    try{
      await syncToRemoteUseCase.call();
    }catch(e){
      emit(NoteRemoteFailure(message: e.toString()));
    }
  }
  Future<void> _syncFromRemote(syncFromRemoteEvent event,Emitter<NoteState> emit) async {
    if (kDebugMode) {
      print("Called --------------------- 1");
    }
    emit(NoteLoading());
    try{
      await syncFromRemoteUseCase.call(event.userid);
      emit(synSuccess());
    }catch(e){
      emit(NoteRemoteFailure(message: e.toString()));
    }
  }
  Future<void> _searchtitle(searchfromlist event,Emitter<NoteState> emit)async{
    if(state is NotesLoaded){
      final currentState=state as NotesLoaded;
      final query=event.value.toLowerCase().trim();
      if (query.isEmpty) {
        emit(NotesLoaded(
          notes: currentState.notes,
          notebook: currentState.notebook,
          filterednotes: currentState.notes,
          filterednotebook: currentState.notebook,
        ));
        return;
      }
      final filterednotes=currentState.notes.where(
          (note)=>note.title.toLowerCase().contains(query)
      ).toList();
      final filteredNotebook=currentState.notebook.where(
          (notebook)=>notebook.title.toLowerCase().contains(query),
      ).toList();
      print("Search query: $query, found notes: ${filterednotes.length}, notebooks: ${filteredNotebook.length}");

      emit(NotesLoaded(notes: currentState.notes, notebook:currentState.notebook,filterednotes: filterednotes,filterednotebook: filteredNotebook));
    }
  }
  Future<void> _pinnote(PinNoteEvent event, Emitter<NoteState> emit) async {
    if (state is NotesLoaded) {
      final currentState = state as NotesLoaded;
      List<Note> updatedList = event.note.type == 'Note'
          ? List.from(currentState.notes)
          : List.from(currentState.notebook);

      final index = updatedList.indexWhere((note) => note.id == event.note.id);

      if (index != -1) {

        final updatedNote = event.note.copyWith(isPinned: !event.note.isPinned);
        updatedList[index] = updatedNote;
        updatedList.sort((a, b) => (b.isPinned ? 1 : 0) - (a.isPinned ? 1 : 0));

        emit(NotesLoaded(
          filterednotes: event.note.type == 'Note' ? updatedList : currentState.notes,
          notes: event.note.type == 'Note' ? updatedList : currentState.notes,
          notebook: event.note.type == 'Note' ? currentState.notebook : updatedList,
          filterednotebook:  event.note.type == 'Note' ? currentState.notebook : updatedList,
        ));

        try {
          await addNoteUseCase.call(updatedNote);
        } catch (e) {
          print("Failed to sync pin to backend: $e");
        }
      }
    }
  }


  Future<void> _addnote(AddnoteEvent event,Emitter<NoteState> emit)async{
    emit(NoteLoading());
    await Future.delayed(Duration(seconds: 2));
    print("Aya hai 1-----------------");
    try{
      final user=await getUserLocallyUsecase.call();
      if(user==null){
        emit(NoteFailure(message: "Unauthorized User"));
        return;
      }
      final newnote=event.note.copyWith(userId:user.uid);
      print("In bloc color---------"+newnote.color.toString());

      await addNoteUseCase.call(newnote);
      print("Aya hai 2---------------------");
      emit(NoteSuccess(message: "Note Added Successfully"));
      return;
    }catch(e){
      print("Aya hai 3----------------------"+e.toString());
      emit(NoteFailure(message: e.toString()));
      return;
    }
  }
  Future<void> _deleteNote(DeletenoteEvent event,Emitter<NoteState> emit)async {
    emit(NoteLoading());
    try{
      await deleteNoteUseCase.call(event.note);
      emit(NoteSuccess(message: "Note Deleted Successfully"));
      add(GetallnotesEvent());
    }catch(e){
      emit(NoteFailure(message: e.toString()));
    }
  }

  Future<void> _getAllNote(GetallnotesEvent event,Emitter<NoteState> emit)async {
    if (kDebugMode) {
      print("Called --------------------- 2");
    }
    emit(NoteLoading());
    final user=await getUserLocallyUsecase.call();
    if(user==null){
      emit(NoteFailure(message: "Unauthorized User"));
      return;
    }
      print('User ID : ${user.uid} ----------------------------');

    try{
      final allnotes=await getAllNotesUseCase.call(user.uid);
      final notes=allnotes.where((e)=>e.type=="Note").toList();
      notes.sort((a, b) => (b.isPinned ? 1 : 0) - (a.isPinned ? 1 : 0));
      final notebook=allnotes.where((e)=>e.type=="Notebook").toList();
      notebook.sort((a, b) => (b.isPinned ? 1 : 0) - (a.isPinned ? 1 : 0));
      emit(NotesLoaded(
          notes: notes,
          notebook: notebook,
        filterednotes: notes,
        filterednotebook: notebook,
      ));
      if (kDebugMode) {
        print("Called --------------------- 3");
      }
      return;
    }catch(e){
      emit(NoteFailure(message: e.toString()));
      return;
    }
  }
}
