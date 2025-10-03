import 'package:flutter/material.dart';
import 'package:food_app/pages/home_page/home_page_view.dart';
import 'package:food_app/pages/login_page/login_page_view.dart';
import 'package:food_app/repos/account_repo.dart';
import 'package:food_app/services/cache_service.dart';
import 'package:get/get.dart';

class SplashPage extends StatelessWidget {
  SplashPage({Key? key}) : super(key: key);

  final AccountRepo accountRepo = Get.find<AccountRepo>();

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Get.off(
        () => accountRepo.isLoggedIn() ? HomePage() : LoginPage(),
        transition: Transition.fade,
      );
    });

    return Scaffold(
      backgroundColor: Colors.blue.shade200,
      body: const Center(
        child: FlutterLogo(
          size: 100,
        ),
      ),
    );
  }
}
