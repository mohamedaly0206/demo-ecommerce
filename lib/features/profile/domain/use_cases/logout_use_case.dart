import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../repo/profile_repo_contract.dart';

@injectable
class LogoutUseCase {
  final ProfileRepoContract _profileRepo;

  LogoutUseCase(this._profileRepo);

  Future<BaseResponse<void>> call() {
    return _profileRepo.logout();
  }
}
