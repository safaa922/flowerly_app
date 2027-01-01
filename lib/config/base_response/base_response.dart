import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flowerly_app/core/constants/app_strings.dart';

sealed class BaseResponse<T> {}

class SuccessBaseResponse<T> extends BaseResponse<T> {
  T data;

  SuccessBaseResponse({required this.data});
}
class ErrorBaseResponse<T> extends BaseResponse<T> {
  String errMessage;

  ErrorBaseResponse.fromErrorMsg(this.errMessage);

  ErrorBaseResponse({Object? errorObj})
      : errMessage = errorObj == null
      ? AppStrings.genericErrorMsg
      : _getErrorMsg(errorObj);

  static String _getErrorMsg(Object error) {
  if (error is DioException) {
    log(
      error.message ?? AppStrings.noDioMessage,
      name: AppStrings.dioException,
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return AppStrings.connectionTimeoutMsg;

      case DioExceptionType.connectionError:
        return AppStrings.noInternetConnectionMsg;

      case DioExceptionType.badResponse:
        final responseData = error.response?.data;

        if (responseData is Map<String, dynamic>) {
          final message = responseData[AppStrings.message];

          if (message is String && message.isNotEmpty) {
            return message;
          }
        }

        final statusCode = error.response?.statusCode ?? 500;

        return _getStatusCodeErrorMsg(statusCode);

      case DioExceptionType.cancel:
        return AppStrings.requestCancelledMsg;

      default:
        return AppStrings.genericErrorMsg;
    }
  }

  return AppStrings.genericErrorMsg;
}

static String _getStatusCodeErrorMsg(int code) {
  switch (code) {
    case 400:
      return AppStrings.invalidRequestMsg;

    case 401:
      return AppStrings.unauthorizedMsg;

    case 403:
      return AppStrings.forbiddenMsg;

    case 404:
      return AppStrings.notFoundMsg;

    case 500:
    case 502:
    case 503:
      return AppStrings.serverErrorMsg;

    default:
      return AppStrings.genericErrorMsg;
  }
}
}