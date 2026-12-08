import 'package:demo_ecommerce/features/auth/login/domain/entities/response/sign_in_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'sign_in_response_dto.g.dart';

SignInResponseDto signInResponseDtoFromJson(String str) =>
    SignInResponseDto.fromJson(json.decode(str));

String signInResponseDtoToJson(SignInResponseDto data) =>
    json.encode(data.toJson());

@JsonSerializable()
class SignInResponseDto {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "firstName")
  final String? firstName;
  @JsonKey(name: "lastName")
  final String? lastName;
  @JsonKey(name: "gender")
  final String? gender;
  @JsonKey(name: "image")
  final String? image;
  @JsonKey(name: "accessToken")
  final String? accessToken;
  @JsonKey(name: "refreshToken")
  final String? refreshToken;

  SignInResponseDto({
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.gender,
    this.image,
    this.accessToken,
    this.refreshToken,
  });

  factory SignInResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SignInResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignInResponseDtoToJson(this);

  SignInResponseEntity toDomain() {
    return SignInResponseEntity(
      id: id,
      username: username,
      email: email,
      firstName: firstName,
      lastName: lastName,
      image: image,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
