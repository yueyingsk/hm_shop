import 'package:hm_shop/constans/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Tokenmanager {
  // 保存token
  String _token="";
  // 初始化
  Future<void> init() async {
    await SharedPreferences.getInstance().then((prefs) {
      _token = prefs.getString(GlobalConstans.TOKEN)??"";
    });
  }
  // 保存token
  Future<void> saveToken(String token) async {
    await SharedPreferences.getInstance().then((prefs) {
      prefs.setString(GlobalConstans.TOKEN, token);
    });
  }
  // 获取token
  String getToken()  {
    return _token;
  }
  // 移除token
  Future<void> removeToken() async {
    await SharedPreferences.getInstance().then((prefs) {
      prefs.remove(GlobalConstans.TOKEN);
    });
    _token = "";
  }
}
final tokenManager = Tokenmanager();
