import 'package:equatable/equatable.dart';

class SignInDataRequestEntity extends Equatable {
  final String username;
  final String password;

  const SignInDataRequestEntity({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}
