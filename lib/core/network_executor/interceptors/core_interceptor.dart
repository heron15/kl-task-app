import 'package:dio/dio.dart';

class CoreInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.validateStatus = (status) {
      if (status == null) return false;

      return status >= 200 && status <= 204;
    };

    super.onRequest(options, handler);
  }
}
