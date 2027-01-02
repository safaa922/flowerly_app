import 'package:flowerly_app/config/base_response/base_response.dart';
import 'package:flowerly_app/config/entities/user_entity.dart';
import 'package:flowerly_app/core/constants/app_strings.dart';
import 'package:flowerly_app/core/storage/token_storage.dart';
import 'package:flowerly_app/core/utils/safe_call.dart';
import 'package:flowerly_app/features/auth/data/datasources/auth_datasource.dart';
import 'package:flowerly_app/features/auth/data/models/auth_response.dart';
import 'package:flowerly_app/features/auth/data/models/register_request.dart';
import 'package:flowerly_app/features/auth/domain/params/register_params.dart';
import 'package:flowerly_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImp implements AuthRepository {
  AuthDatasource authDatasource;
  final TokenStorage tokenStorage;
  AuthRepositoryImp(this.authDatasource, this.tokenStorage);

  RegisterRequest registerParamsToRequest(RegisterParams params){
    return RegisterRequest(email: params.email, firstName: params.firstName, gender: params.gender, lastName: params.lastName, password: params.password, phone: params.phone, rePassword: params.rePassword);
  }
  @override
  Future<BaseResponse<UserEntity>> register(RegisterParams params) async{
    RegisterRequest request = registerParamsToRequest(params);
    final response = await  safeCall(()=>authDatasource.register(request));
    switch(response){
      case SuccessBaseResponse<AuthResponse>():
      final token = response.data.token;
      if(token!=null){
        await tokenStorage.saveToken(token, persist: false);
      }
      final userEntity =  response.data.user!.toDomain();
      return SuccessBaseResponse<UserEntity>(data: userEntity);

      case ErrorBaseResponse<AuthResponse>():
      return ErrorBaseResponse(errorObj: response.errMessage);

      default:
      return ErrorBaseResponse(errorObj: AppStrings.genericErrorMsg);

    }
  }

}