// Dice Rolling App
// Derick Walker

import "package:flutter/material.dart";
import "dart:math";

void main()
{
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget
{
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context)
  {
    return MaterialApp
    (
      title: "Dice App",
      home: DiceHome(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}

class DiceHome extends StatefulWidget
{
  @override
  State<DiceHome> createState() => DiceHomeState();
}

class DiceHomeState extends State<DiceHome>
{
  final Random random = Random();
  List<int> diceValues = [1, 1, 1, 1, 1];
  List<bool> diceHeld = [false, false, false, false, false];

  void rollDice()
  {
    setState(() {
      for (int i = 0; i < 5; i++)
      {
        if (!diceHeld[i])
        {
          diceValues[i] = random.nextInt(6) + 1;
        }
      }
    });
  }

  void toggleHold(int index)
  {
    setState(() {
      diceHeld[index] = !diceHeld[index];
    });
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold
    (
      appBar: AppBar(title: const Text("Dice App")),
      body: Center
      (
        child: Column
        (
          mainAxisAlignment: MainAxisAlignment.center,
          children:
          [
            const Text
            (
              "Click dice to hold/unhold",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Row
            (
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) =>
                DiceWidget
                (
                  value: diceValues[index],
                  isHeld: diceHeld[index],
                  onTap: () => toggleHold(index),
                )
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton
            (
              onPressed: rollDice,
              style: ElevatedButton.styleFrom
              (
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              ),
              child: const Text
              (
                "ROLL DICE",
                style: TextStyle(fontSize: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DiceWidget extends StatelessWidget
{
  final int value;
  final bool isHeld;
  final VoidCallback onTap;

  const DiceWidget({
    super.key,
    required this.value,
    required this.isHeld,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context)
  {
    return GestureDetector
    (
      onTap: onTap,
      child: Container
      (
        width: 60,
        height: 60,
        decoration: BoxDecoration
        (
          color: isHeld ? Colors.green.shade300 : Colors.white,
          border: Border.all(width: 2, color: isHeld ? Colors.green.shade700 : Colors.black),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center
        (
          child: buildDots(),
        ),
      ),
    );
  }

  Widget buildDots()
  {
    return Stack
    (
      children: getDotPositions(value).map((position) =>
        Positioned
        (
          left: position.dx,
          top: position.dy,
          child: Container
          (
            width: 10,
            height: 10,
            decoration: const BoxDecoration
            (
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
        )
      ).toList(),
    );
  }

  List<Offset> getDotPositions(int value)
  {
    const double left = 12.0;
    const double center = 25.0;
    const double right = 38.0;
    const double top = 12.0;
    const double middle = 25.0;
    const double bottom = 38.0;

    switch (value)
    {
      case 1:
        return [Offset(center, middle)];
      case 2:
        return [Offset(left, top), Offset(right, bottom)];
      case 3:
        return [Offset(left, top), Offset(center, middle), Offset(right, bottom)];
      case 4:
        return [Offset(left, top), Offset(right, top), Offset(left, bottom), Offset(right, bottom)];
      case 5:
        return [Offset(left, top), Offset(right, top), Offset(center, middle), Offset(left, bottom), Offset(right, bottom)];
      case 6:
        return [Offset(left, top), Offset(right, top), Offset(left, middle), Offset(right, middle), Offset(left, bottom), Offset(right, bottom)];
      default:
        return [];
    }
  }
}

