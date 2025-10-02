import 'package:first_app/widgets/dice_roller.dart';
import 'package:flutter/material.dart';


// ignore: must_be_immutable
class GradientContainer extends StatelessWidget {
   const GradientContainer({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 96, 0, 113),
            Color.fromARGB(255, 83, 0, 178),
            Color.fromARGB(255, 96, 0, 113),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: DiceRoller() 
      ),
    );
  }
}