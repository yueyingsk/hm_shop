import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:hm_shop/viewmodels/Login.dart';

class UserInfoController extends GetxController{
  var userInfo =UserInfo.fromJson({}).obs;
  // 登录成功后，更新用户信息
  void updateUserInfo(UserInfo info) {
    userInfo.value = info;
  }
}
