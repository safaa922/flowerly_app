
import 'package:flowerly_app/config/base_response/base_response.dart';
import 'package:flowerly_app/config/entities/user_entity.dart';
import 'package:flowerly_app/features/auth/domain/params/register_params.dart';

abstract interface class AuthRepository {
  Future<BaseResponse<UserEntity>> register(RegisterParams params);
}