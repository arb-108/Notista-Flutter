import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../entities/note/notemodel.dart';

class GetAllNotesUseCase{
  NoteRepository noteRepository;
  GetAllNotesUseCase(this.noteRepository);

  Future<List<Note>> call(String userID)=>noteRepository.Getnotes(userID);
}