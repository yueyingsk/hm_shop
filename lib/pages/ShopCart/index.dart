import 'package:flutter/material.dart';

class ShopCartView extends StatefulWidget {
  const ShopCartView({super.key});

  @override
  State<ShopCartView> createState() => _ShopCartViewState();
}

class _ShopCartViewState extends State<ShopCartView> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("购物车"),
    );
  }
}
