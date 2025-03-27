import 'package:flutter/material.dart';
import 'package:toku_app/components/Category.dart';
import 'package:toku_app/screens/numbers_page.dart';
import 'package:toku_app/screens/colors_page.dart';
import 'package:toku_app/screens/members_page.dart';
import 'package:toku_app/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff1f334b),
        appBar: AppBar(
          backgroundColor: Color(0xff1f334b),
          title: Text('Toku App',
              style: TextStyle(
                color: Colors.redAccent,
                fontFamily: 'Pacifico',
                fontSize: 24,
                shadows: [
                  Shadow(
                    color: Colors.black,
                    blurRadius: 4,
                    offset: Offset(1, 1),
                  ),
                ],
              )),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(right: 30),
              child: Text.rich(TextSpan(
                text: "The best way to learn ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontFamily: 'Rowdies',
                  wordSpacing: 2,
                ),
                children: [
                  TextSpan(
                    text: 'Japanese',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontSize: 34,
                      fontFamily: 'Rowdies',
                      wordSpacing: 2,
                    ),
                  ),
                  TextSpan(
                    text: '. Easy, Fast, and Fun',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontFamily: 'Rowdies',
                      wordSpacing: 2,
                    ),
                  ),
                ],
              )),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 25),
                Category(
                  title: 'Numbers',
                  color: Color(0xff6c74e1),
                  image: 'assets/icons/123.png',
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => NumbersPage()));
                  },
                ),
                SizedBox(height: 25),
                Category(
                  title: 'Colors',
                  color: Color(0xffe15f6c),
                  image: 'assets/icons/art.png',
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => ColorsPage()));
                  },
                ),
                SizedBox(height: 25),
                Category(
                    title: 'Family Members',
                    color: Color(0xff48A6A7),
                    image: 'assets/icons/family.png',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MembersPage()));
                    }),
                SizedBox(height: 25),
                Category(
                    title: 'Phrases',
                    color: Color.fromARGB(220, 254, 196, 49),
                    image: 'assets/icons/speech-bubble.png',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PhrasesPage()));
                    }),
              ],
            ),
          ],
        ));
  }
}
