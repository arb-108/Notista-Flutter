import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../entities/note/notemodel.dart';

class SyncToRemoteUseCase{
  NoteRepository noteRepository;
  SyncToRemoteUseCase(this.noteRepository);

  Future<void> call()=>noteRepository.syncToRemote();
}