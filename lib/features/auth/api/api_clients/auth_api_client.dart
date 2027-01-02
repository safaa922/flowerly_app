import 'package:dio/dio.dart';
import 'package:flowerly_app/core/constants/app_endpoints.dart';
import 'package:flowerly_app/features/auth/data/models/auth_response.dart';
import 'package:flowerly_app/features/auth/data/models/register_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_client.g.dart';

@RestApi()
@LazySingleton()

abstract class AuthApiClient {
  @factoryMethod
  factory AuthApiClient(Dio dio) = _AuthApiClient;

  @POST(AppEndpoints.register)
  Future<AuthResponse> register(@Body() RegisterRequest request);

}