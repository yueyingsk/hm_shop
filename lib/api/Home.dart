import 'package:hm_shop/constans/index.dart';
import 'package:hm_shop/utils/DioRequest.dart';
import 'package:hm_shop/viewmodels/Home.dart';
import 'package:hm_shop/viewmodels/Mine.dart';

Future<List<BannerListItem>> getBannerList() async {
  final result = await dioRequest.get(HttpConstans.BANNER_LIST);
  // print(result);
  return (result as List).map((e) => BannerListItem.fromJson(e)).toList();
}

//分类列表
Future<List<CategoryListItem>> getCategoryList() async {
  final result = await dioRequest.get(HttpConstans.CATEGORY_LIST);
  return (result as List).map((e) => CategoryListItem.fromJson(e)).toList();
}

// 商品列表
Future<Recommendation> getProductList() async {
  final result = await dioRequest.get(HttpConstans.PRODUCT_LIST);
  return Recommendation.fromJson(result);
}

// 热门商品列表
Future<Recommendation> getInVogueList() async {
  final result = await dioRequest.get(HttpConstans.IN_VOGUE_LIST);
  return Recommendation.fromJson(result);
}

// 一站推荐
Future<Recommendation> getOnestopList() async {
  final result = await dioRequest.get(HttpConstans.ONESTOP_LIST);
  return Recommendation.fromJson(result);
}

// 商品列表
Future<List<RecommendListItem>> getCommendList(
  Map<String, dynamic> params,
) async {
  final result = await dioRequest.get(
    HttpConstans.COMMEND_LIST,
    queryParameters: params,
  );
  // print(result);
  return (result as List).map((e) => RecommendListItem.fromJson(e)).toList();
}
// 猜你喜欢列表
Future<ProductResponse> getGuessLikeList(
  Map<String, dynamic> params,
) async {
  final result = await dioRequest.get(
    HttpConstans.GUESS_LIKE_LIST,
    queryParameters: params,
  );
  // print(result);
  return ProductResponse.fromJson(result);
}
