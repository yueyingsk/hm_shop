import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:hm_shop/api/Home.dart';
import 'package:hm_shop/components/Home/HmMoreList.dart';
import 'package:hm_shop/components/mine/MeGuess.dart';
import 'package:hm_shop/stores/TokenManager.dart';
import 'package:hm_shop/stores/UserInfoController.dart';
import 'package:hm_shop/viewmodels/Home.dart';
import 'package:hm_shop/viewmodels/Login.dart';

class PersonView extends StatefulWidget {
  const PersonView({super.key});

  @override
  State<PersonView> createState() => _PersonViewState();
}

class _PersonViewState extends State<PersonView> {
  List<RecommendListItem> _commendList = [];
  final UserInfoController _userInfoController = Get.find();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _getCommendList();
      }
    });
    _getCommendList();
  }

  bool isLoading = false;
  bool hasMore = true;
  final Map<String, dynamic> _commendListParams = {"page": 1, "pageSize": 10};

  var _scrollController = ScrollController();

  Future<void> _getCommendList() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    getGuessLikeList(_commendListParams).then(
      (value) => setState(() {
        _commendList.addAll(value.items);
        isLoading = false;
        if (value.items.length < _commendListParams["pageSize"]) {
          hasMore = false;
        }
        _commendListParams["page"]++;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(child: _userInfo()),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: Container(
              height: 100,
              margin: EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("订单信息"),
            ),
          ),
          SliverPersistentHeader(delegate: MeGuess(), pinned: true),
          //列表
          HmMoreList(commendList: _commendList),
        ],
      ),
    );
  }

  Future<void> _refresh() async {
    _commendListParams["page"] = 1;
    _commendList.clear();
    await _getCommendList();
  }

  Widget? _userInfo() {
    return Stack(
      children: [
        Container(
          height: 200,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 60),
          //渐变色
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.lightBlue],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
          alignment: Alignment.bottomLeft,
          child: Obx(
            () => Row(
              children: [
                ClipOval(
                  child: _userInfoController.userInfo.value.id.isNotEmpty
                      ? Image.network(
                          _userInfoController.userInfo.value.avatar,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          "lib/assets/tehui.png",
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (_userInfoController.userInfo.value.id.isEmpty) {
                        Navigator.pushNamed(context, "/login");
                      }
                    },
                    child: Text(
                      _userInfoController.userInfo.value.id.isNotEmpty
                          ? _userInfoController.userInfo.value.nickname
                          : "请登录",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("提示"),
                        content: Text("确定退出登录吗？"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("取消"),
                          ),
                          TextButton(
                            onPressed: () async {
                              await tokenManager.removeToken();
                              _userInfoController.updateUserInfo(
                                UserInfo.fromJson({}),
                              );
                              setState(() {});
                              Navigator.pop(context);
                            },
                            child: Text("确定"),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text(
                    _userInfoController.userInfo.value.id.isNotEmpty
                        ? "退出登录"
                        : "",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 100,
          margin: EdgeInsets.only(top: 150, left: 10, right: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.orangeAccent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text("会员中心"),
        ),
      ],
    );
  }
}
