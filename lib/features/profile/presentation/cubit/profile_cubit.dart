import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../config/base_response/base_response.dart';
import '../../../../config/base_state/base_state.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/use_cases/get_current_user_use_case.dart';
import '../../domain/use_cases/logout_use_case.dart';
import 'profile_state.dart';

@lazySingleton
class ProfileCubit extends Cubit<ProfileState> {
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LogoutUseCase _logoutUseCase;

  ProfileCubit(
    this._getCurrentUserUseCase,
    this._logoutUseCase,
  ) : super(const ProfileState());

  @override
  void emit(ProfileState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> getCurrentUser() async {
    emit(state.copyWith(userState: const BaseState(isLoading: true)));
    final response = await _getCurrentUserUseCase.call();
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<UserEntity> successResponse:
        emit(
          state.copyWith(
            userState: BaseState(isLoading: false, data: successResponse.data),
          ),
        );
      case ErrorBaseResponse<UserEntity> errorResponse:
        emit(
          state.copyWith(
            userState: BaseState(
              isLoading: false,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(logoutState: const BaseState(isLoading: true)));
    final response = await _logoutUseCase.call();
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          const ProfileState(
            logoutState: BaseState(isLoading: false, data: true),
          ),
        );
      case ErrorBaseResponse<void> errorResponse:
        emit(
          state.copyWith(
            logoutState: BaseState(
              isLoading: false,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }
}
