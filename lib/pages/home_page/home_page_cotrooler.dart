import 'package:flutter/material.dart';
import 'package:food_app/pages/login_page/login_page_view.dart';
import 'package:food_app/repos/account_repo.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {
  AccountRepo accountRepo = Get.find<AccountRepo>();

  Rx<int> counter = 0.obs;

  void increaseCounter() {
    counter.value++;
  }

  getUserToken() {
    return accountRepo.getCurrentUser().token;
  }

  void logout() {
    Get.defaultDialog(
        title: "Logout!",
        content: Text("Are you sure to logout?"),
        actions: [
          TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text("No")),
          TextButton(
              onPressed: () {
                accountRepo.logout();
                Get.off(() => LoginPage());
              },
              child: Text("Yes")),
        ]);
  }
}
