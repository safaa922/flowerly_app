
import 'package:flowerly_app/config/base_response/base_response.dart';
import 'package:flowerly_app/config/entities/user_entity.dart';
import 'package:flowerly_app/features/auth/domain/params/register_params.dart';
import 'package:flowerly_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RegisterUsecase {
  final AuthRepository authRepository;

  RegisterUsecase(this.authRepository);

  Future<BaseResponse<UserEntity>> call(RegisterParams request) async {
    return await authRepository.register(request);
  }
}