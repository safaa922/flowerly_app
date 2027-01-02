import 'package:flowerly_app/config/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.g.dart';
@JsonSerializable()
class User {
    @JsonKey(name: "firstName")
    final String? firstName;
    @JsonKey(name: "lastName")
    final String? lastName;
    @JsonKey(name: "email")
    final String? email;
    @JsonKey(name: "gender")
    final String? gender;
    @JsonKey(name: "phone")
    final String? phone;
    @JsonKey(name: "photo")
    final String? photo;
    @JsonKey(name: "role")
    final String? role;
    @JsonKey(name: "wishlist")
    final List<dynamic>? wishlist;
    @JsonKey(name: "_id")
    final String? id;
    @JsonKey(name: "addresses")
    final List<dynamic>? addresses;
    @JsonKey(name: "createdAt")
    final DateTime? createdAt;

    User({
        this.firstName,
        this.lastName,
        this.email,
        this.gender,
        this.phone,
        this.photo,
        this.role,
        this.wishlist,
        this.id,
        this.addresses,
        this.createdAt,
    });

    factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

    Map<String, dynamic> toJson() => _$UserToJson(this);

     UserEntity toDomain() {
    return UserEntity(
      firstName: firstName,
      lastName: lastName,
      email: email,
      gender: gender,
      phone: phone,
      photo: photo,
      role: role,
      wishlist: wishlist,
      id: id,
      addresses: addresses,
      createdAt: createdAt,
    );
  }
}