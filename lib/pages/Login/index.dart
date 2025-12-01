import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hm_shop/api/User.dart';
import 'package:hm_shop/stores/TokenManager.dart';
import 'package:hm_shop/stores/UserInfoController.dart';
import 'package:hm_shop/utils/ToastUtils.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _loginKey = GlobalKey<FormState>();
  bool _isChecked = false;
  TextEditingController _accountController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  UserInfoController _userInfoController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("登录"), centerTitle: true),
      body: Form(
        key: _loginKey,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "账号密码登录",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _accountController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "请输入手机号";
                  }
                  if (!RegExp(r'^1[3-9]\d{9}$').hasMatch(value)) {
                    return "请输入正确的手机号";
                  }
                  return null;
                },
                style: TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: "请输入手机号",
                  fillColor: Colors.grey[300],
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  isCollapsed: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "请输入密码";
                  }
                  if (value.length < 6) {
                    return "密码不能少于6位";
                  }
                  return null;
                },
                style: TextStyle(fontSize: 14),
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "请输入密码",
                  fillColor: Colors.grey[300],
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  isCollapsed: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                ),
              ),
              SizedBox(height: 10),
              _checkLisence(),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  onPressed: () {
                    if (_loginKey.currentState!.validate()) {
                      // 检查是否勾选了用户协议和隐私政策
                      if (!_isChecked) {
                        ToastUtils.show(context, "请先勾选用户协议和隐私政策");
                        return;
                      }
                      // 登录
                      login({
                        "account": _accountController.text,
                        "password": _passwordController.text,
                      }).then((value) {
                        if (value is DioException) {
                          ToastUtils.show(context, value.toString());
                          return;
                        }
                        ToastUtils.show(context, "登录成功");
                        // 登录成功后，更新用户信息
                        _userInfoController.updateUserInfo(value);
                        // 登录成功后，保存token
                        tokenManager.saveToken(value.token);
                        Navigator.pop(context);
                      });
                    }
                  },
                  child: Text(
                    "登录",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  //登录按钮


  Widget _checkLisence() {
    return CheckboxListTile(
      //选择框在前面
      controlAffinity: ListTileControlAffinity.leading,
      //选择框和标题间距
      contentPadding: EdgeInsets.symmetric(horizontal: 0),
      checkboxShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      side: BorderSide(color: Colors.grey),
      checkColor: Colors.white,
      activeColor: Colors.lightBlue,
      title: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: "查看并同意", style: TextStyle(fontSize: 14)),
            TextSpan(
              text: "用户协议",
              style: TextStyle(fontSize: 14, color: Colors.lightBlue),
            ),
            TextSpan(text: "和", style: TextStyle(fontSize: 14)),
            TextSpan(
              text: "隐私政策",
              style: TextStyle(fontSize: 14, color: Colors.lightBlue),
            ),
          ],
        ),
      ),
      value: _isChecked,
      onChanged: (value) {
        setState(() {
          _isChecked = value!;
        });
      },
    );
  }
}
