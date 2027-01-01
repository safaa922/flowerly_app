import 'package:dio/dio.dart';
import 'package:flowerly_app/core/constants/app_endpoints.dart';
import 'package:flowerly_app/core/network/interceptor.dart';

import 'package:injectable/injectable.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio provideDio(AuthInterceptor authInterceptor) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(authInterceptor);

    return dio;
  }
}
