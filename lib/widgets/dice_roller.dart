import 'dart:math';

import 'package:first_app/widgets/text_style_widget.dart';
import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

var activeDiceImage = 'assets/dice-1.png';
var randomDiceRoll = 1;

void rollDice() {
  randomDiceRoll = Random().nextInt(6) + 1;
  activeDiceImage = 'assets/dice-$randomDiceRoll.png';
}

class _DiceRollerState extends State<DiceRoller> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image(height: 300, width: 300, image: AssetImage(activeDiceImage)),
        SizedBox(height: 10),
        TextButton(
          style: ButtonStyle(
            fixedSize: WidgetStateProperty.all(Size(210, 55)),
            backgroundColor: WidgetStateProperty.all(Colors.purple),
          ),
          onPressed: () {
            setState(() {
              rollDice();
            });
          },
          child: CustomTextStyle(text: 'Roll The Dice'),
        ),
      ],
    );
  }
}
