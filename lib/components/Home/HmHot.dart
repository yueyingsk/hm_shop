import 'package:flutter/material.dart';
import 'package:hm_shop/pages/Home/index.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HmHot extends StatefulWidget {
  final String type;
  final Recommendation recommendation;
  const HmHot({super.key, required this.recommendation, required this.type});

  @override
  State<HmHot> createState() => _HmHotState();
}

class _HmHotState extends State<HmHot> {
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
          widget.type == HotType.inVogue ? "爆款推荐" : "一站买全",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 5),
        Text(
          widget.type == HotType.inVogue ? "最受欢迎" : "精心优选",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  Widget _getProductList() {
    return Row(
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _getListItems(),
          ),
        ),
      ],
    );
  }

  List<GoodsItem> _getGoodsItems() {
    if (widget.recommendation.subTypes.isEmpty) {
      return [];
    }
    return widget.recommendation.subTypes.first.goodsItems.items
        .take(2)
        .toList();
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
              width: 60,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  "lib/assets/tehui.png",
                  width: 60,
                  height: 100,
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
