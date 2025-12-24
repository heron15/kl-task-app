import 'package:dio/dio.dart';
import '../models/network_response.dart';
import 'error_mapper.dart';

class ErrorMapperImpl implements ErrorMapper {
  @override
  NetworkResponse mapError(Exception e) {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return NetworkResponse(
            statusCode: -1,
            data: {'message': 'Connection timeout. Please try again.'},
          );
        case DioExceptionType.badResponse:
          return NetworkResponse(
            statusCode: e.response?.statusCode ?? -1,
            data: e.response?.data ?? {'message': 'Request failed'},
          );
        case DioExceptionType.cancel:
          return NetworkResponse(
            statusCode: -1,
            data: {'message': 'Request cancelled'},
          );
        case DioExceptionType.connectionError:
          return NetworkResponse(
            statusCode: -1,
            data: {'message': 'No internet connection'},
          );
        default:
          return NetworkResponse(
            statusCode: -1,
            data: {'message': 'An unexpected error occurred'},
          );
      }
    }
    
    return NetworkResponse(
      statusCode: -1,
      data: {'message': e.toString()},
    );
  }
}

