import 'package:dio/dio.dart';

class RequestModel {
  final String path;
  final Map<String, dynamic>? queryParams;
  final FormData? formData;
  final Map<String, dynamic>? body;
  final Map<String, String>? headers;

  RequestModel({
    required this.path,
    this.queryParams,
    this.formData,
    this.body,
    this.headers,
  });
}
