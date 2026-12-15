import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if(kDebugMode) {
      debugPrint('REQUEST: ${options.method}');
      debugPrint('URL: ${options.uri}');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if(kDebugMode) {
      debugPrint('RESPONSE: ${response.statusCode}');
      debugPrint('RESPONSE: ${response.requestOptions.uri}');
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if(kDebugMode) {
      debugPrint('API ERROR: ${err.message}');
      debugPrint('STATUS: ${err.response?.statusCode}');
    }
    handler.next(err);
  }
}
