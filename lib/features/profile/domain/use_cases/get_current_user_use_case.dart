import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/user_entity.dart';
import '../repo/profile_repo_contract.dart';

@injectable
class GetCurrentUserUseCase {
  final ProfileRepoContract _profileRepo;

  GetCurrentUserUseCase(this._profileRepo);

  Future<BaseResponse<UserEntity>> call() {
    return _profileRepo.getCurrentUser();
  }
}
