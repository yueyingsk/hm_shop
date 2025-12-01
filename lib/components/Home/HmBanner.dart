import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/Home.dart';

class HmBanner extends StatefulWidget {
  final List<BannerListItem> bannerList;

  const HmBanner({super.key, required this.bannerList});

  @override
  State<HmBanner> createState() => _HmBannerState();
}

class _HmBannerState extends State<HmBanner> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [getBannerSlider(), getSearch(),getDots()]);
  }

  Widget getBannerSlider() {
    return CarouselSlider(
      carouselController: _carouselController,
      items: List.generate(
        widget.bannerList.length,
            (int index) =>
            Image.network(widget.bannerList[index].imgUrl, fit: BoxFit.cover,width: double.infinity,),
      ),
      options: CarouselOptions(
        height: 250,
        autoPlay: true,
        viewportFraction: 1.0,
        onPageChanged: (index, reason) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget getSearch() {
    return Container(
      width: double.infinity,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
      decoration: BoxDecoration(
        color: Color.fromRGBO(0, 0, 0, 0.5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text("搜索", style: TextStyle(color: Colors.white)),
    );
  }

  Widget getDots() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 20,
      child: SizedBox(
      width: double.infinity,
      height: 5,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.bannerList.length,
              (int index) =>
              GestureDetector(
                onTap: () => _carouselController.animateToPage(index),
                child: AnimatedContainer(
                  width: _currentIndex==index?40:20,
                  height: 5,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: (_currentIndex==index) ? Colors.white : Color.fromRGBO(255, 255, 255, 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ), duration: Duration(milliseconds: 300),
                ),
              ),
        ),
      ),
    ));
  }
}
