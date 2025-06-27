import 'dart:developer';
import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../const/const_api.dart';
import '../storage/storage_helper.dart';
import 'exceptions.dart';
import 'network_helper.dart';

class DioNetworkHelper extends NetworkHelper {

  DioNetworkHelper() : super.create();

  final Dio _dio = DioInstance().dio;

  Map<String, String> get _headers =>
      {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'ngrok-skip-browser-warning': 'true',

        if(StorageHelper().hasToken)
          'Authorization': 'Bearer ${StorageHelper().token}'
      };


  @override
  Future<AppResponse> get(String url, {Map<String, String>? headers}) =>
      _handle(() async {
        var response = await _dio.get(
          url,
          options: Options(

            headers: {
              ..._headers,
              if(headers != null)
                ...headers
            },
          ),
        );
        log(url);
        log(_headers.toString());
        log(response.toString());
        return response.appResponse;
      });


  @override
  Future<AppResponse> post(String url, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    Map<String, String>? files,
  }) =>
      _handle(() async {
        final data = {
          if(body != null)
            ...body,
          if(files != null)
            ...(files.map(
                    (key, value) =>
                    MapEntry(key, MultipartFile.fromFileSync(value))
            )),

        };
        var response = await _dio.post(
          url,
          data: FormData.fromMap(data),
          options: Options(
            headers: {
              ..._headers,
              if(headers != null)
                ...headers
            },
          ),
        );
        return response.appResponse;
      });

  @override
  Future<AppResponse> delete(
      String url,
      {Map<String, dynamic>? headers}) =>
      _handle(() async {
      var response = await _dio.delete(
        url,
        options: Options(
          headers: {
            ..._headers,
            if(headers != null)
              ...headers
          },
        ),
      );
      return response.appResponse;
    });





  Future<AppResponse> _handle(Future<AppResponse> Function() process) async {
    try {
      return await process();
    } on DioException catch (e) {
      if (e.response == null) {
        throw ConnectionError();
      }
      throw ServerError(
        code: e.response!.statusCode ?? 500,
        data: e.response!.data,
        message: e.response!.data?['message'],
      );
    } catch (e) {
      rethrow;
    }
  }
}
extension DioToAppResponse on Response {

  AppResponse get appResponse => AppResponse(
    data: data,
    code: statusCode ?? 200,
    headers: headers.map.map(
            (k,v) => MapEntry(k, v.join())
    ),
  );
}


class DioInstance  {
  Dio? _dio;

  Dio get dio => _dio ?? _instantiate();

  Dio _instantiate() {
    Dio dio = Dio(
      BaseOptions(
          connectTimeout: const Duration(seconds: 25),
          baseUrl: ConstApi.baseUrl,
          receiveDataWhenStatusError: true,
          sendTimeout: const Duration(seconds: 25),
          receiveTimeout: const Duration(seconds: 25)),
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