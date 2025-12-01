import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HmCommend extends StatefulWidget {
  final Recommendation recommendation;

  const HmCommend({super.key, required this.recommendation});

  @override
  State<HmCommend> createState() => _HmCommendState();
}

class _HmCommendState extends State<HmCommend> {
  List<GoodsItem> _getGoodsItems() {
    if (widget.recommendation.subTypes.isEmpty) {
      return [];
    }
    return widget.recommendation.subTypes.first.goodsItems.items
        .take(3)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color.fromRGBO(232, 135, 135, 0.10196078431372549),
      ),
      child: Column(children: [getTitle(), _getProductList()]),
    );
  }

  Widget getTitle() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "特惠推荐",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 5),
        Text("精选省攻略"),
      ],
    );
  }

  Widget _getProductList() {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset("lib/assets/tehui.png", width: 100, height: 140),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _getListItems(),
          ),
        ),
      ],
    );
  }

  List<Widget> _getListItems() {
    final List<GoodsItem> list = _getGoodsItems();
    return List.generate(list.length, (int index) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              list[index].picture,
              width: 80,
              height: 140,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  "lib/assets/tehui.png",
                  width: 80,
                  height: 140,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFE74C4E),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.only(top: 5),
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            child: Text(
              "￥${list[index].price.toString()}",
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
        ],
      );
    });
  }
}
