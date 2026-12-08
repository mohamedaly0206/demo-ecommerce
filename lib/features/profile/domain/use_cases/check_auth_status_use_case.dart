import 'package:injectable/injectable.dart';

import '../repo/profile_repo_contract.dart';

@injectable
class CheckAuthStatusUseCase {
  final ProfileRepoContract _profileRepo;

  CheckAuthStatusUseCase(this._profileRepo);

  Future<bool> call() {
    return _profileRepo.isLoggedIn();
  }
}
