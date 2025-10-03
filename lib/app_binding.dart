import 'package:food_app/repos/account_repo.dart';
import 'package:food_app/services/api_client_service.dart';
import 'package:food_app/services/cache_service.dart';
import 'package:get/get.dart';

import 'pages/home_page/home_page_cotrooler.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CacheService());
    Get.put(ApiClientService());
    Get.lazyPut(() => AccountRepo());
    Get.lazyPut(() => HomePageController());
  }
}
