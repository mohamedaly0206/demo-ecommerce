import 'package:demo_ecommerce/features/auth/sign_up/domain/entities/request/sign_up_data_request_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up_request.g.dart';

@JsonSerializable()
class SignUpRequest {
  @JsonKey(name: "firstName")
  final String? firstName;
  @JsonKey(name: "lastName")
  final String? lastName;
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "password")
  final String? password;

  SignUpRequest({
    this.firstName,
    this.lastName,
    this.username,
    this.email,
    this.password,
  });

  factory SignUpRequest.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpRequestToJson(this);

  factory SignUpRequest.fromDomain(SignUpDataRequestEntity entity) {
    return SignUpRequest(
      firstName: entity.firstName,
      lastName: entity.lastName,
      username: entity.username,
      email: entity.email,
      password: entity.password,
    );
  }
}
