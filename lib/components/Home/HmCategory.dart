import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HmCategory extends StatefulWidget {
  final List<CategoryListItem> categoryList;

  const HmCategory({super.key, required this.categoryList});

  @override
  State<HmCategory> createState() => _HmCategoryState();
}

class _HmCategoryState extends State<HmCategory> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: 10),
        itemCount: widget.categoryList.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: Color.fromRGBO(204, 212, 216, 0.41),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Image.network(widget.categoryList[index].picture,width: 40,height: 40,),
              Text(widget.categoryList[index].name),
            ],),
          );
        },
      ),
    );
  }
}
