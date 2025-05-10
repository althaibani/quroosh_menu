import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../../../model/api_constants.dart';

abstract class RemoteDataSourceBase {
  Future<dynamic> getDataRequest({
    required String endPoint,
    required Map<String, dynamic> query,
    ProgressCallback? onReceiveProgress,
  });

  Future<dynamic> postDataRequest({
    required String endPoint,
    required Map<String, dynamic> headers,
    required Object? data,
  });
}

class RemoteDataSource implements RemoteDataSourceBase {
  static Dio dio = Dio();
  static initialDio() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstantsV2.baseUrl,
        receiveDataWhenStatusError: true,
        receiveTimeout: Duration(minutes: 2),
        connectTimeout: Duration(minutes: 2),
      ),
    );
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      error: true,
      requestHeader: false,
      responseHeader: false,
      request: true,
      responseBody: true,
    ));
    (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient dioClient) {
      dioClient.badCertificateCallback =
      ((X509Certificate cert, String host, int port) => true);
      return dioClient;
    };

    return dio;
  }


  @override
  Future<Response> getDataRequest({
    required String endPoint,
    required Map<String, dynamic> query,
    ProgressCallback? onReceiveProgress,
  }) async {
    (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient dioClient) {
      dioClient.badCertificateCallback =
      ((X509Certificate cert, String host, int port) => true);
      return dioClient;
    };
    var response = await dio.get(endPoint,
        queryParameters: query,onReceiveProgress:onReceiveProgress);
    log("resp>>${response.data}");
    log("resp>>${response.realUri}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response;
    } else {
      throw Exception('${response.statusMessage}');
    }
  }

  @override
  Future<Response> postDataRequest({
    required String endPoint,
    required Map<String, dynamic> headers,
    required Object? data,
  }) async {
    try {
      (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
          (HttpClient dioClient) {
        dioClient.badCertificateCallback =
        ((X509Certificate cert, String host, int port) => true);
        return dioClient;
      };

      var response = await dio.post(endPoint, data: data, options: Options(headers:headers ),);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response;
    } else {
      throw Exception('${response.statusMessage}');
     }
    }on DioError catch (e) {
      throw Exception('${e.message}');
    } catch (e) {
      print("$e postAuthorizeRequest");
      throw Exception('${e.toString()}');
    }
  }
}

