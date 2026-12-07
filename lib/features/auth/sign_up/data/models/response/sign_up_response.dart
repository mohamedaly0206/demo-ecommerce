import 'package:demo_ecommerce/features/auth/sign_up/domain/entities/response/sign_up_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up_response.g.dart';

@JsonSerializable()
class SignUpResponse {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "firstName")
  final String? firstName;
  @JsonKey(name: "lastName")
  final String? lastName;
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "image")
  final String? image;

  SignUpResponse({
    this.id,
    this.firstName,
    this.lastName,
    this.username,
    this.email,
    this.image,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpResponseToJson(this);

  SignUpResponseEntity toDomain() {
    return SignUpResponseEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      image: image,
    );
  }
}
