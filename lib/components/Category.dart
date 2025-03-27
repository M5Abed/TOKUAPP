import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Category extends StatelessWidget {
  Category({super.key, this.title, this.color, this.image, this.onTap});
  String? title;
  Color? color;
  String? image;
  VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 40),
        width: double.infinity,
        height: 75,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
            child: ListTile(
          leading: Image.asset(image!),
          title: Text(
            title!,
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),
        )),
      ),
    );
  }
}
