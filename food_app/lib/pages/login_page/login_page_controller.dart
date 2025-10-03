import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:food_app/models/app_resopnse.dart';
import 'package:food_app/models/user_model.dart';
import 'package:food_app/pages/home_page/home_page_view.dart';
import 'package:food_app/repos/account_repo.dart';
import 'package:food_app/services/cache_service.dart';
import 'package:get/get.dart';

class LoginPageController extends GetxController {
  AccountRepo accountRepo = Get.find<AccountRepo>();
  CacheService cacheService = Get.find<CacheService>();
  var formKey = GlobalKey<FormState>();

  RxBool isFirstTime = false.obs;
  RxBool obscureTextState = true.obs;

  var loadingState = false.obs;

  var emailController = TextEditingController(text: "eve.holt@reqres.in");
  var passwordController = TextEditingController(text: "cityslicka");

  void changeObscureText() {
    obscureTextState.toggle();
  }

  void login() async {
    isFirstTime.value = true;
    bool allFieldsValid = formKey.currentState!.validate();
    if (allFieldsValid) {
      loadingState.value = true;
      AppResponse appResponse = await accountRepo.login(
          emailController.text.trim(), passwordController.text.trim());
      loadingState.value = false;
      if (appResponse.success) {
        //UserModel userModel = appResponse.data;
        //cacheService.saveLoggedInUser(userModel);
        Get.off(() => HomePage());
      } else {
        Get.dialog(
          AlertDialog(
            title: Text("Error"),
            content: Text(appResponse.errorMessage!),
            actions: [
              TextButton(
                onPressed: () {},
                child: Text("Ok"),
              ),
            ],
          ),
        );
      }
    }
  }
}
