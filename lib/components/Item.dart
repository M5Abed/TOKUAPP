import 'package:flutter/material.dart';
import 'package:toku_app/components/ItemInfo.dart';
import 'package:toku_app/models/ItemModel.dart';

class Item extends StatelessWidget {
  final ItemModel item;
  final color;
  const Item({super.key, required this.item, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      color: color,
      child: Row(
        children: [
          Container(color: Colors.white38, child: Image.asset(item.image!)),
          Expanded(child: ItemInfo(item: item)),
        ],
      ),
    );
  }
}
