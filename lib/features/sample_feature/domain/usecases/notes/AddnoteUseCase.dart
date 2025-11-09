import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../entities/note/notemodel.dart';

class AddNoteUseCase{
  NoteRepository noteRepository;
  AddNoteUseCase(this.noteRepository);

  Future<void> call(Note note)=>noteRepository.Addnote(note);
}