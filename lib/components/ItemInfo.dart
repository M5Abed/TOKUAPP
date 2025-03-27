import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku_app/models/ItemModel.dart';

class ItemInfo extends StatelessWidget {
  final ItemModel item;
  const ItemInfo({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.jpName,
                style: TextStyle(fontSize: 16),
              ),
              Text(
                item.enName,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
        Spacer(
          flex: 1,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: IconButton(
              onPressed: () {
                final player = AudioPlayer();
                player.play(AssetSource(item.audio));
              },
              icon: Icon(
                Icons.play_arrow,
                size: 40,
                color: Colors.black,
              )),
        )
      ],
    );
  }
}
