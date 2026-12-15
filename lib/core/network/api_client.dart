import 'package:dio/dio.dart';
import 'package:estore_mobile/config/app_config.dart';
import 'package:estore_mobile/core/network/api_exception.dart';
import 'package:estore_mobile/core/network/api_interceptor.dart';
import 'package:estore_mobile/core/network/api_result.dart';

class ApiClient {
  late final Dio dio;
  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json'
        }
      )
    );
    dio.interceptors.add(ApiInterceptor());
  }

  Future<ApiResponse<dynamic>> get(String path) async {
    try {
      final response = await dio.get(path);
      return response.data;
    } on DioException catch(e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<ApiResponse<dynamic>> post(String path, dynamic data) async {
    try{
      final response = await dio.post(path, data: data);
      return response.data;
    } on DioException catch(e){
      throw ApiException.fromDioError(e);
    }
  }

  Future<ApiResponse<dynamic>> put(String path, dynamic data) async {
    try{
      final response = await dio.put(path, data: data);
      return response.data;
    } on DioException catch(e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<ApiResponse<dynamic>> delete(String path) async {
    try {
       final response = await dio.delete(path);
       return response.data;
    } on DioException catch(e) {
      throw ApiException.fromDioError(e);
    }
  }
}