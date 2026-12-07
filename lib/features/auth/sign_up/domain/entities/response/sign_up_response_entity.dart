import 'package:equatable/equatable.dart';

class SignUpResponseEntity extends Equatable {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? email;
  final String? image;

  const SignUpResponseEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.username,
    this.email,
    this.image,
  });

  @override
  List<Object?> get props => [id, firstName, lastName, username, email, image];
}
