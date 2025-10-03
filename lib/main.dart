import 'package:flutter/material.dart';
import 'package:food_app/pages/home_page/home_page_view.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app_binding.dart';
import 'pages/animation_page.dart';
import 'pages/splash_page/splash_page_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppBinding().dependencies();
  await GetStorage.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      home: AnimationPage(),
    );
  }
}
