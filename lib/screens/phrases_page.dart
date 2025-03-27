import 'package:flutter/material.dart';
import 'package:toku_app/components/Phrases.dart';
import 'package:toku_app/models/ItemModel.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({
    super.key,
  });

  final List<ItemModel> phrases = const [
    ItemModel(
        jpName: 'Kimasu ka?',
        enName: 'Are you coming?',
        audio: 'sounds/phrases/are_you_coming.wav',),
    ItemModel(
        jpName: 'Go kibun wa ikagadesu ka?',
        enName: 'How are you feeling?',
        audio: 'sounds/phrases/how_are_you_feeling.wav'),
    ItemModel(
        jpName: 'Namae wa nanidesu ka?',
        enName: 'What is your name?',
        audio: 'sounds/phrases/what_is_your_name.wav'),
    ItemModel(
        jpName: 'Doko ni iku no?',
        enName: 'where are you going?',
        audio: 'sounds/phrases/where_are_you_going.wav'),
    ItemModel(
        jpName: 'Hai. Watashi wa kite imasu.',
        enName: 'yes im coming',
        audio: 'sounds/phrases/yes_im_coming.wav'),
    ItemModel(
        jpName: 'Watashi wa anime ga daisukide.',
        enName: 'I love anime',
        audio: 'sounds/phrases/i_love_anime.wav'),
    ItemModel(
        jpName: 'Watashi wa puroguramingu ga daisukide.',
        enName: 'I love programming',
        audio: 'sounds/phrases/i_love_programming.wav'),
    ItemModel(
        jpName: 'Puroguramingu wa kantandesu.',
        enName: 'Programming is easy',
        audio: 'sounds/phrases/programming_is_easy.wav'),
    ItemModel(
        jpName: 'Kōdoku suru koto o wasurenaide kudasai.',
        enName: 'Dont forget to subscribe',
        audio: 'sounds/phrases/dont_forget_to_subscribe.wav'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(220, 254, 196, 49),
      appBar: AppBar(
        backgroundColor: Color(0xff1f334b),
        title: Text('Phrases', style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return Phrases(
            item: phrases[index],
            color: Color.fromARGB(220, 254, 196, 49),
          );
        },
      ),
    );
  }
}
