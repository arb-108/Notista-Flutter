import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../entities/note/notemodel.dart';

class DeleteNoteUseCase{
  NoteRepository noteRepository;
  DeleteNoteUseCase(this.noteRepository);

  Future<void> call(Note note)=>noteRepository.Deletenote(note);
}