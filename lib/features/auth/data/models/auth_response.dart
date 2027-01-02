import 'package:flowerly_app/features/auth/data/models/user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.g.dart';
@JsonSerializable()
class AuthResponse {
 @JsonKey(name: "message")
    final String? message;
    @JsonKey(name: "user")
    final User? user;
    @JsonKey(name: "token")
    final String? token;

    AuthResponse({
        this.message,
        this.user,
        this.token,
    });
    factory AuthResponse.fromJson(Map<String,dynamic>json)=>_$AuthResponseFromJson(json);
     Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}