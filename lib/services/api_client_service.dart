import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

const kBaseUrl = "https://reqres.in/api/";

class ApiClientService extends GetxService {
  late dio.Dio _dio;

  ApiClientService() {
    _dio = dio.Dio(dio.BaseOptions(
      //baseUrl: kBaseUrl,
      connectTimeout: Duration(seconds: 30),
      /* validateStatus: (int? status) {
            return status! > 500;
          }),*/
    ));

    /* _dio.interceptors.add(dio.InterceptorsWrapper(
        */ /*onRequest: (option, _) {
      print(option.path);
      print(option.data);
    },*/ /*
        onResponse: (response, _) {
      print(response.statusCode);
    }, onError: (DioException error, ErrorInterceptorHandler iHndler) {
      print("Error ======> ${error.message}");
    }));*/
  }

  Future getRequest(String url, Map<String, dynamic> params) async {
    try {
      dio.Response response = await _dio.get(
        url,
        queryParameters: params,
      );

      if (response.statusCode == 400) {
        Exception("Eroor : ${response.data}");
      }
      return response;
    } on TimeoutException catch (e) {
      Exception("Timeout");
    } catch (e) {
      Exception("Something went wrong");
    }
  }

  Future<dio.Response?> postRequest(
      String url, Map<String, dynamic>? params, dynamic body) async {
    print(url);

    try {
      dio.Response response = await _dio.post(
        url,
        queryParameters: params,
        data: body,
      );
      print(response.requestOptions.path);
      print(response.statusCode);
      if (response.statusCode == 400) {
        Exception("Eroor : ${response.data}");
      }
      print(response.data);
      return response;
    } on TimeoutException catch (e) {
      Exception("Timeout");
    } catch (e) {
      Exception("Something went wrong");
    }
  }

  Future putRequest(
      String url, Map<String, dynamic> params, dynamic body) async {
    try {
      dio.Response response = await _dio.put(
        url,
        queryParameters: params,
        data: body,
      );
      if (response.statusCode == 400) {
        Exception("Eroor : ${response.data}");
      }
      return response;
    } on TimeoutException catch (e) {
      Exception("Timeout");
    } catch (e) {
      Exception("Something went wrong");
    }
  }

  Future patchRequest(
      String url, Map<String, dynamic> params, dynamic body) async {
    try {
      dio.Response response = await _dio.patch(
        url,
        queryParameters: params,
        data: body,
      );
      if (response.statusCode == 400) {
        Exception("Eroor : ${response.data}");
      }
      return response;
    } on TimeoutException catch (e) {
      Exception("Timeout");
    } catch (e) {
      Exception("Something went wrong");
    }
  }

  Future deleteRequest(
      String url, Map<String, dynamic> params, dynamic body) async {
    try {
      dio.Response response = await _dio.delete(
        url,
        queryParameters: params,
        data: body,
      );
      if (response.statusCode == 400) {
        Exception("Eroor : ${response.data}");
      }
      return response;
    } on TimeoutException catch (e) {
      Exception("Timeout");
    } catch (e) {
      Exception("Something went wrong");
    }
  }
}
