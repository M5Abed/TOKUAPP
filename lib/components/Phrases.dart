import 'package:flutter/material.dart';
import 'package:toku_app/components/ItemInfo.dart';
import 'package:toku_app/models/ItemModel.dart';

class Phrases extends StatelessWidget {
  const Phrases({super.key, required this.item, this.color});
  final ItemModel item;
  final color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: ItemInfo(item: item),
    );
  }
}
