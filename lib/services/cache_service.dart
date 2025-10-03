import 'package:food_app/models/user_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

const kUserKey = "kUserKey";

class CacheService extends GetxService {
  late GetStorage box;

  CacheService() {
    box = GetStorage();
  }

  void saveLoggedInUser(UserModel userModel) {
    box.write(kUserKey, userModel.toRawJson());
  }

  UserModel getLoggedInUser() => UserModel.fromRawJson(box.read(kUserKey));

  bool isLoggedIn() => box.hasData(kUserKey);

  void logout() => box.remove(kUserKey);
}
