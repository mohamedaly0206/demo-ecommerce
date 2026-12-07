import 'package:demo_ecommerce/features/auth/login/domain/entities/request/sign_in_data_request_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';


part 'sign_in_data_request_dto.g.dart';

SignInDataRequestDto signInDataRequestFromJson(String str) =>
    SignInDataRequestDto.fromJson(json.decode(str));

String signInDataRequestToJson(SignInDataRequestDto data) =>
    json.encode(data.toJson());

@JsonSerializable()
class SignInDataRequestDto {
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "password")
  final String? password;

  SignInDataRequestDto({this.username, this.password});

  factory SignInDataRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignInDataRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignInDataRequestDtoToJson(this);

  factory SignInDataRequestDto.fromDomain(SignInDataRequestEntity entity) {
    return SignInDataRequestDto(
      username: entity.username,
      password: entity.password,
    );
  }
}
