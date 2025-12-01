import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HmMoreList extends StatefulWidget {
  const HmMoreList({super.key, required this.commendList});
  final List<RecommendListItem> commendList;

  @override
  State<HmMoreList> createState() => _HmMoreListState();
}

class _HmMoreListState extends State<HmMoreList> {
  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemCount: widget.commendList.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: getGridItem(index),
        );
      },
    );
  }

  Widget getGridItem(int index) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                widget.commendList[index].picture,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  "lib/assets/tehui.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 40,
                  child: Text(widget.commendList[index].name),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      "¥${widget.commendList[index].price}",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        widget.commendList[index].price,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          //中划线
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ),
                    Text(
                      "${widget.commendList[index].payCount}人付款",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
