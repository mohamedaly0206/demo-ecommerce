import 'package:equatable/equatable.dart';

class SignInResponseEntity extends Equatable {
  final int? id;
  final String? username;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? image;
  final String? accessToken;
  final String? refreshToken;

  const SignInResponseEntity({
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.image,
    this.accessToken,
    this.refreshToken,
  });

  @override
  List<Object?> get props => [
        id,
        username,
        email,
        firstName,
        lastName,
        image,
        accessToken,
        refreshToken,
      ];
}
