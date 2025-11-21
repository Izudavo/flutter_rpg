import 'package:flutter/material.dart';
import 'package:flutter_rpg/models/character.dart';
import 'package:flutter_rpg/screens/home/character_card.dart';
import 'package:flutter_rpg/shared/styled_button.dart';
import 'package:flutter_rpg/shared/styled_text.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // CREATING A LIST VIEW WIDGET
 // List characters = ['mario', 'luigi', 'peach', 'toad', 'bowser', 'koopa'];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: StyledTitle('Your Characters'), centerTitle: true),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: characters.length,
                itemBuilder: (_, index) {
                  return CharacterCard(characters[index]);

                  // commenting out so to use a reuseable card widget instead
                  //Container(
                  // color: Colors.grey[800],
                  //  padding: const EdgeInsets.all(40),
                  //  margin: const EdgeInsets.only(bottom: 40),
                  //  child: Text(characters[index]),//starting from 0 = mario
                  //    );
                },
              ),
            ), // use expanded for constraints to screen size

            StyledButton(
              onPressed: () {},
              child: const StyledHeading('Create New'),
            ),
          ],
        ),
      ),
    );
  }
}
