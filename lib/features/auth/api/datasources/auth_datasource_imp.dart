
import 'package:flowerly_app/features/auth/api/api_clients/auth_api_client.dart';
import 'package:flowerly_app/features/auth/data/datasources/auth_datasource.dart';
import 'package:flowerly_app/features/auth/data/models/auth_response.dart';
import 'package:flowerly_app/features/auth/data/models/register_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthDatasource)
class AuthDatasourceImp implements AuthDatasource {
  final AuthApiClient authApiClient;

  AuthDatasourceImp(this.authApiClient);

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    return await authApiClient.register(request);
  }
}