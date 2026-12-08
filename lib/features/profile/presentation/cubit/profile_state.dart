import 'package:equatable/equatable.dart';

import '../../../../config/base_state/base_state.dart';
import '../../domain/entities/user_entity.dart';

class ProfileState extends Equatable {
  final BaseState<UserEntity> userState;
  final BaseState<bool> logoutState;

  const ProfileState({
    this.userState = const BaseState<UserEntity>(),
    this.logoutState = const BaseState<bool>(),
  });

  ProfileState copyWith({
    BaseState<UserEntity>? userState,
    BaseState<bool>? logoutState,
  }) {
    return ProfileState(
      userState: userState ?? this.userState,
      logoutState: logoutState ?? this.logoutState,
    );
  }

  @override
  List<Object?> get props => [userState, logoutState];
}
