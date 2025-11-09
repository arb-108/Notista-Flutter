import 'package:notista/features/sample_feature/domain/repositories/note/noteRepository.dart';

import '../../entities/note/notemodel.dart';

class SyncFromRemoteUseCase{
  NoteRepository noteRepository;
  SyncFromRemoteUseCase(this.noteRepository);

  Future<void> call(String userID)=>noteRepository.syncFromRemote(userID);
}