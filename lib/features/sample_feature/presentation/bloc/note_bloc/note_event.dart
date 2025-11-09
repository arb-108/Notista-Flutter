part of 'note_bloc.dart';
class NoteEvent extends Equatable {
  const NoteEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddnoteEvent extends NoteEvent{
  final Note note;
  const AddnoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class DeletenoteEvent extends NoteEvent{
  final Note note;
  const DeletenoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class PinNoteEvent extends NoteEvent{
  final Note note;
  const PinNoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class GetallnotesEvent extends NoteEvent{

}
class GetnotebookEvent extends NoteEvent{

}
class GetnotesEvent extends NoteEvent{

}
class UpdateNoteEvent extends NoteEvent{
  final Note note;
  const UpdateNoteEvent({required this.note});

  @override
  List<Object?> get props => [note];
}

class PinNotebookEvent extends NoteEvent{
  final String noteId;
  const PinNotebookEvent({required this.noteId});

  @override
  List<Object?> get props => [noteId];
}

class syncToRemoteEvent extends NoteEvent{}
class syncFromRemoteEvent extends NoteEvent{
  final String userid;
  syncFromRemoteEvent({required this.userid});
  @override
  List<Object?> get props => [userid];
}

class searchfromlist extends NoteEvent{
  String value;
  searchfromlist(this.value);
  @override
  List<Object?> get props => [value];
}
