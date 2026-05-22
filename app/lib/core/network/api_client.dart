import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/toast_util.dart';

class ApiClient {
  late Dio dio;

  ApiClient() {
    dio = Dio(BaseOptions(
      baseUrl: 'http://localhost:38080/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // 在此处添加Token等
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        
        if (kDebugMode) {
          print('==> [REQ] ${options.method} ${options.uri}');
          if (options.data != null) print('==> [DATA] ${options.data}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          print('<== [RES] ${response.statusCode} ${response.requestOptions.uri}');
        }
        // 这里可以根据后端的 {code, message, data} 进行通用解析拦截
        final data = response.data;
        if (data is Map && data.containsKey('code')) {
          final code = data['code'];
          if (code != 200 && code != 0) {
            ToastUtil.showError(data['message'] ?? '请求失败');
          }
        }
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        if (kDebugMode) {
          print('<== [ERR] ${e.message}');
        }
        // 统一处理错误
        String message = '网络异常，请稍后重试';
        if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
          message = '请求超时';
        } else if (e.response != null) {
          final statusCode = e.response?.statusCode;
          if (statusCode == 401) {
            message = '登录已过期，请重新登录';
            // 可以触发退出登录逻辑
          } else if (statusCode == 403) {
            message = '暂无权限';
          } else if (statusCode == 404) {
            message = '接口不存在';
          } else if (statusCode == 500) {
            message = '服务器内部错误';
          }
        }
        ToastUtil.showError(message);
        return handler.next(e);
      }
    ));
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return await dio.post(path, data: data);
  }
}

// 全局单例
final apiClient = ApiClient();
