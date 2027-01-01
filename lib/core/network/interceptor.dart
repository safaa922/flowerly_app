import 'package:dio/dio.dart';
import 'package:flowerly_app/core/constants/app_constants.dart';
import 'package:flowerly_app/core/storage/token_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;

  AuthInterceptor(this._tokenStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  )async {
    final token = await _tokenStorage.getToken();

    if (token != null && token.isNotEmpty) {
      options.headers[AppConstants.tokenKey] = token;
    }

    handler.next(options);
  }
}