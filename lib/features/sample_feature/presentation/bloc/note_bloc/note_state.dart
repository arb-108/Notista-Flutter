part of 'note_bloc.dart';

class NoteState extends Equatable {
  const NoteState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class NoteInitial extends NoteState {
  @override
  List<Object> get props => [];
}

class NoteLoading extends NoteState{
  @override
  List<Object> get props => [];
}
class NoteRemoteFailure extends NoteState {
  final String message;

  const NoteRemoteFailure({this.message = "Remote Sync Failed"});

  @override
  List<Object?> get props => [message];
}

class NotesLoaded extends NoteState{
  final List<Note> notes;
  final List<Note> filterednotes;
  final List<Note> notebook;
  final List<Note> filterednotebook;

  const NotesLoaded({required this.filterednotes, required this.filterednotebook, required this.notes,required this.notebook});

  @override
  List<Object?> get props => [notes,notebook,filterednotes,filterednotebook];
}

class NoteSuccess extends NoteState{
  final String message;

  const NoteSuccess({this.message = "Operation successful"});

  @override
  List<Object?> get props => [message];
}

class synSuccess extends NoteState{
  @override
  List<Object?> get props => [];
}


class NoteFailure extends NoteState{
  final String message;

  const NoteFailure({this.message = "Operation Failed"});

  @override
  List<Object?> get props => [message];
}

class NoteSelected extends NoteState {
  final Note note;

  const NoteSelected(this.note);

  @override
  List<Object?> get props => [note];
}

