import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_page_cotrooler.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final HomePageController controller = Get.find<HomePageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Token => ${controller.getUserToken()}"),
          ElevatedButton(
              onPressed: () {
                controller.logout();
              },
              child: Text("Logout")),
        ],
      )),
    );
  }
}
