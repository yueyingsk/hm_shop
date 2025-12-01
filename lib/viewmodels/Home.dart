class BannerListItem {
  String id;
  String imgUrl;

  BannerListItem(this.id, this.imgUrl);

  factory BannerListItem.fromJson(Map<String, dynamic> json) {
    return BannerListItem(json["id"], json["imgUrl"]);
  }
}

class CategoryListItem {
  String id;
  String name;
  String picture;
  List<CategoryListItem>? children; // 改为可空类型

  CategoryListItem(this.id, this.name, this.picture, this.children);

  factory CategoryListItem.fromJson(Map<String, dynamic> json) {
    // 需要递归转换children数组
    List<CategoryListItem>? childrenList;

    // 检查children是否存在且不为null
    if (json["children"] != null && json["children"] is List) {
      // 递归转换List<dynamic>为List<CategoryListItem>
      childrenList = (json["children"] as List)
          .map(
            (item) => CategoryListItem.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } else {
      childrenList = null; // 如果没有children或格式不正确，设为null
    }

    return CategoryListItem(
      json["id"],
      json["name"],
      json["picture"],
      childrenList,
    );
  }
}

class Recommendation {
  final String id;
  final String title;
  final List<SubType> subTypes;

  Recommendation({
    required this.id,
    required this.title,
    required this.subTypes,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      id: json['id'],
      title: json['title'],
      subTypes: (json['subTypes'] as List<dynamic>)
          .map((item) => SubType.fromJson(item))
          .toList(),
    );
  }
}

class SubType {
  final String id;
  final String title;
  final GoodsItems goodsItems;

  SubType({required this.id, required this.title, required this.goodsItems});

  factory SubType.fromJson(Map<String, dynamic> json) {
    return SubType(
      id: json['id'],
      title: json['title'],
      goodsItems: GoodsItems.fromJson(json['goodsItems']),
    );
  }
}

class GoodsItems {
  final int counts;
  final int pageSize;
  final int pages;
  final int page;
  final List<GoodsItem> items;

  GoodsItems({
    required this.counts,
    required this.pageSize,
    required this.pages,
    required this.page,
    required this.items,
  });

  factory GoodsItems.fromJson(Map<String, dynamic> json) {
    return GoodsItems(
      counts: json['counts'],
      pageSize: json['pageSize'],
      pages: json['pages'],
      page: json['page'],
      items: (json['items'] as List<dynamic>)
          .map((item) => GoodsItem.fromJson(item))
          .toList(),
    );
  }
}

class GoodsItem {
  final String id;
  final String name;
  final String? desc;
  final String price;
  final String picture;
  final int orderNum;

  GoodsItem({
    required this.id,
    required this.name,
    this.desc,
    required this.price,
    required this.picture,
    required this.orderNum,
  });

  factory GoodsItem.fromJson(Map<String, dynamic> json) {
    return GoodsItem(
      id: json['id'],
      name: json['name'],
      desc: json['desc'], // desc可能为null，直接赋值
      price: json['price'],
      picture: json['picture'],
      orderNum: json['orderNum'],
    );
  }
}

class RecommendListItem {
  final String id;
  final String name;
  final String price;
  final String picture;
  final int payCount;
  final int orderNum;

  RecommendListItem({
    required this.id,
    required this.name,
    required this.price,
    required this.picture,
    required this.payCount,
    required this.orderNum,
  });

  factory RecommendListItem.fromJson(Map<String, dynamic> json) {
    return RecommendListItem(
      // 处理空值情况
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      price: json['price']?.toString() ??"",
      picture: json['picture'] ?? "",
      payCount: int.parse(json['payCount']?.toString() ?? "0"),
      orderNum: int.parse(json['orderNum']?.toString() ?? "0"),
    );
  }
}
