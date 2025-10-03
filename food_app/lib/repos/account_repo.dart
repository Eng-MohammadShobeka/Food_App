import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:food_app/models/app_resopnse.dart';
import 'package:food_app/models/user_model.dart';
import 'package:food_app/services/api_client_service.dart';
import 'package:food_app/services/cache_service.dart';
import 'package:get/get.dart';
import "package:dio/dio.dart" as dio;

class AccountRepo extends GetxService {
  ApiClientService apiClientService = Get.find<ApiClientService>();
  CacheService cacheService = Get.find<CacheService>();

  Future<AppResponse<UserModel>> login(String email, String password) async {
    AppResponse<UserModel> appResponse = AppResponse();
    var body = {
      "email": email,
      "password": password,
    };

    try {
      dio.Response? response = await apiClientService.postRequest(
        "${kBaseUrl}login",
        null,
        jsonEncode(body),
      );
      appResponse.success = true;
      appResponse.data = UserModel.fromMap(response!.data);
      cacheService.saveLoggedInUser(appResponse.data!);
    } catch (e) {
      appResponse.success = false;
      appResponse.errorMessage = e.toString();
    }
    return appResponse;
  }

  bool isLoggedIn() => cacheService.isLoggedIn();

  void logout() => cacheService.logout();

  UserModel getCurrentUser() => cacheService.getLoggedInUser();
}
