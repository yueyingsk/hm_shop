import 'package:hm_shop/viewmodels/Home.dart';

class ProductResponse {
  final int counts;
  final int pageSize;
  final int pages;
  final int page;
  final List<RecommendListItem> items;

  ProductResponse({
    required this.counts,
    required this.pageSize,
    required this.pages,
    required this.page,
    required this.items,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    // 对每个字段进行判空处理
    final counts = json['counts'] as int? ?? 0;
    final pageSize = json['pageSize'] as int? ?? 0;
    final pages = json['pages'] as int? ?? 0;
    final page = json['page'] as int? ?? 1;

    // 处理items数组的判空和类型转换
    final itemsList = json['items'] as List<dynamic>? ?? [];
    final items = itemsList
        .map((item) => RecommendListItem.fromJson(item as Map<String, dynamic>))
        .toList();

    return ProductResponse(
      counts: counts,
      pageSize: pageSize,
      pages: pages,
      page: page,
      items: items,
    );
  }

}

