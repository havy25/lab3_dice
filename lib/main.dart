import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceRolling());
}

class DiceRolling extends StatelessWidget {
  const DiceRolling({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DiceRollingScreen(),
    );
  }
}

class DiceRollingScreen extends StatefulWidget {
  const DiceRollingScreen({super.key});

  @override
  _DiceRollingScreenState createState() => _DiceRollingScreenState();
}

class _DiceRollingScreenState extends State<DiceRollingScreen> {
  int currentImage = 0;

  List<String> images = [
    'assets/dice1.jpg',
    'assets/dice2.jpg',
    'assets/dice3.jpg',
    'assets/dice4.jpg',
    'assets/dice5.jpg',
    'assets/dice6.jpg',
  ]; // khoi tao list chua cac hinh anh

  void rollDice() {
    setState(() {
      currentImage = Random().nextInt(6); //goi ham random
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Dice rolling'), centerTitle: true),
        body: Center(
          child: Column(
            children: [
              //hinh anh xuc xac
              Image.asset(images[currentImage], width: 200, height: 200),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: rollDice,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: const Text(
                    'Click here to roll a dice',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
