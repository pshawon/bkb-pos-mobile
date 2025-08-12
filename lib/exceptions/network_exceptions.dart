import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final DioException? dioException;

  NetworkException._(this.message, [this.dioException]);

  @override
  String toString() => 'Error: $message';

  factory NetworkException.requestCancelled(DioException e) =>
      NetworkException._("Request to API server was cancelled", e);

  factory NetworkException.unauthorized (DioException e) =>
      NetworkException._("Unauthorized access - 401",e);
  factory NetworkException.forbidden (DioException e) =>
      NetworkException._("Access to request is forbidden - 403", e);
  factory NetworkException.notFound(DioException e) =>
      NetworkException._("Requested resource not found - 404", e);
  factory NetworkException.timeout (DioException e) =>
      NetworkException._("Connection to API timeout",e);
  factory NetworkException.noInternet (DioException e) =>
    NetworkException._("No internet connection",e);
  factory NetworkException.serverError (DioException e) =>
    NetworkException._("Internet Server error -500",e);
  factory NetworkException.unexpected(DioException e) =>
    NetworkException._("Unexpected Error Occurred",e);

  factory NetworkException.fromDioException (DioException e) {
    switch (e.type){
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkException.timeout(e);

      case DioExceptionType.cancel:
        return NetworkException.requestCancelled(e);

      case DioExceptionType.badResponse :
        final status = e.response?.statusCode;
        if(status == 401) return NetworkException.unauthorized(e);
        if(status == 403) return NetworkException.forbidden(e);
        if(status == 404) return NetworkException.notFound(e);
        if(status == 500) return NetworkException.serverError(e);
        return NetworkException.unexpected(e);

      case DioExceptionType.connectionError :
        return NetworkException.noInternet(e);

      case DioExceptionType.unknown :
      default:
        return NetworkException.unexpected(e);
    }
  }
}