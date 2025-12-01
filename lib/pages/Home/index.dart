import 'package:flutter/material.dart';
import 'package:hm_shop/api/Home.dart';
import 'package:hm_shop/components/Home/HmBanner.dart';
import 'package:hm_shop/components/Home/HmCategory.dart';
import 'package:hm_shop/components/Home/HmCommend.dart';
import 'package:hm_shop/components/Home/HmHot.dart';
import 'package:hm_shop/components/Home/HmMoreList.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<BannerListItem> _bannerList = [
    // BannerListItem("1", "https://pic4.zhimg.com/v2-7ad649b7153a0b0389a55d0766c3d6d3_r.jpg"),
    // BannerListItem("2", "https://ts1.tc.mm.bing.net/th/id/R-C.7988f205e8fc553749d171c2ab82d649?rik=LnKxhKUUZ5vfNw&riu=http%3a%2f%2fwww.xmamiga.com%2fwp-content%2fuploads%2f2019%2f05%2fFlutter%E5%BA%94%E7%94%A8-1024x543.png&ehk=wjVbdZY8OkN8v6QgMMid47qwOUAy45F%2fsRoGjM68Vqg%3d&risl=&pid=ImgRaw&r=0"),
    // BannerListItem("3", "https://imgconvert.csdnimg.cn/aHR0cHM6Ly91cGxvYWQtaW1hZ2VzLmppYW5zaHUuaW8vdXBsb2FkX2ltYWdlcy8xNDE0MDI0OC1lNWRmYWFkZGNmMTlkMTE1LmpwZw?x-oss-process=image/format,png")
  ];
  //分类列表
  List<CategoryListItem> _categoryList = [];
  // 商品列表
  Recommendation _recommendation = Recommendation(
    id: '',
    title: '',
    subTypes: [],
  );
  // 热门商品列表
  Recommendation _inVogue = Recommendation(id: '', title: '', subTypes: []);
  // 一站推荐
  Recommendation _onestop = Recommendation(id: '', title: '', subTypes: []);
  // 商品列表
  List<RecommendListItem> _commendList = [];

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _getCommendList();
      }
    });
    // 初始化时自动刷新
    Future.microtask(() {
      _refreshIndicatorKey.currentState?.show();
    });
  }

  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _refreshIndicatorKey,
      onRefresh: onRefresh,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(child: HmBanner(bannerList: _bannerList)),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(child: HmCategory(categoryList: _categoryList)),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(child: HmCommend(recommendation: _recommendation)),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: Flex(
              direction: Axis.horizontal,
              children: [
                Expanded(
                  child: HmHot(recommendation: _inVogue, type: HotType.inVogue),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: HmHot(recommendation: _onestop, type: HotType.onestop),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          HmMoreList(commendList: _commendList),
        ],
      ),
    );
  }

  int _page = 1;
  bool isLoading = false;
  bool hasMore = true;
  Future<void> _getCommendList() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    int pageLimit = _page * 10;
    getCommendList({"limit": pageLimit}).then(
      (value) => setState(() {
        _commendList = value;
        isLoading = false;
        if (value.length < pageLimit) {
          hasMore = false;
        }
        _page++;
      }),
    );
  }

  Future<void> onRefresh() async {
    _page = 1;
    isLoading = false;
    _commendList.clear();
    hasMore = true;
    await _getBannerList();
    await _getCategoryList();
    await _getProductList();
    await _getInVogueList();
    await _getOnestopList();
    await _getCommendList();
    setState(() {});
  }

  Future<void> _getBannerList() async {
    _bannerList = await getBannerList();
  }

  Future<void> _getCategoryList() async {
    _categoryList = await getCategoryList();
  }

  Future<void> _getProductList() async {
    _recommendation = await getProductList();
  }

  Future<void> _getInVogueList() async {
    _inVogue = await getInVogueList();
  }

  Future<void> _getOnestopList() async {
    _onestop = await getOnestopList();
  }
}

class HotType {
  static const inVogue = 'inVogue';
  static const onestop = 'onestop';
}
