import 'package:hm_shop/constans/index.dart';
import 'package:hm_shop/utils/DioRequest.dart';
import 'package:hm_shop/viewmodels/Login.dart';

// 登录
Future<UserInfo> login(Map<String,dynamic> params) async {
  final result = await dioRequest.post(
    HttpConstans.LOGIN,
    params: params,
  );
  // print(result);
  return UserInfo.fromJson(result);
}
// 获取用户信息
Future<UserInfo> getUserInfo() async {
  final result = await dioRequest.get(
    HttpConstans.USER_INFO,
  );
  print(result);
  return UserInfo.fromJson(result);
}
