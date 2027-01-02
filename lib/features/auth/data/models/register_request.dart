
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_request.g.dart';
@JsonSerializable()

class RegisterRequest {

  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String rePassword;
  final String phone;
  final String gender;

  RegisterRequest({
   required this.email,
   required this.firstName,
   required this.gender,
   required this.lastName,
   required this.password,
   required this.phone,
   required this.rePassword
  });
  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}