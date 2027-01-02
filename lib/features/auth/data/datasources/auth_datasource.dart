
import 'package:flowerly_app/features/auth/data/models/auth_response.dart';
import 'package:flowerly_app/features/auth/data/models/register_request.dart';

abstract interface class AuthDatasource {
  Future<AuthResponse> register(RegisterRequest request);
}