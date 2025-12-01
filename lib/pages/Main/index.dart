import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hm_shop/api/User.dart';
import 'package:hm_shop/pages/Category/index.dart';
import 'package:hm_shop/pages/Home/index.dart';
import 'package:hm_shop/pages/Mine/index.dart';
import 'package:hm_shop/pages/ShopCart/index.dart';
import 'package:hm_shop/stores/TokenManager.dart';
import 'package:hm_shop/stores/UserInfoController.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}
int _currentIndex = 0;
class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    _initUserInfo();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(
        index: _currentIndex,
        children: [
          HomeView(),
          CategoryView(),
          ShopCartView(),
          PersonView(),
        ],
      )),
      bottomNavigationBar: BottomNavigationBar(items: getBottomItems(),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.lightBlue,
        showUnselectedLabels: true,
      ),
    );
  }
  final UserInfoController _userInfoController = Get.put(UserInfoController());
  // 初始化用户信息
  Future<void> _initUserInfo() async {
    // 初始化token
    await tokenManager.init();
    // 初始化用户信息
    print("tokenManager.getToken():${tokenManager.getToken()}");
    if(tokenManager.getToken().isNotEmpty){
      _userInfoController.updateUserInfo(await getUserInfo());
    }
  }
}
List<BottomNavigationBarItem> getBottomItems() {
  return [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: "首页",
    ),BottomNavigationBarItem(
      icon: Icon(Icons.category_outlined),
      activeIcon: Icon(Icons.category),
      label: "分类",
    ),BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart_outlined),
      activeIcon: Icon(Icons.shopping_cart),
      label: "购物车",
    ),BottomNavigationBarItem(
      icon: Icon(Icons.person_outlined),
      activeIcon: Icon(Icons.person),
      label: "我的",
    ),
  ];
}
