import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../const/const_api.dart';

class DioInstance  {
  Dio? _dio;

  Dio get dio => _dio ?? _instantiate();

  Dio _instantiate() {
    Dio dio = Dio(
      BaseOptions(
          connectTimeout: const Duration(seconds: 30),
          baseUrl: ConstApi.baseUrl,
          receiveDataWhenStatusError: true,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30)),
    );

    if (!kReleaseMode) {
      dio.interceptors.add(PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
          enabled: kDebugMode,
          filter: (options, args) {
            // don't print requests with uris containing '/posts'
            if (options.path.contains('/posts')) {
              return false;
            }
            // don't print responses with unit8 list data
            return !args.isResponse || !args.hasUint8ListData;
          }));
    }

    HttpClientAdapter makeHttpClientAdapter() {
      final adapter = HttpClientAdapter() as BrowserHttpClientAdapter;
      adapter.withCredentials = true;
      return adapter;
    }

    return dio;
  }
}