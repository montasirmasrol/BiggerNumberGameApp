import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BiggerNumberGameFlutter());
}

class BiggerNumberGameFlutter extends StatelessWidget {
  const BiggerNumberGameFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bigger Number Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int number1 = 0;
  int number2 = 0;
  int score = 0;
  String result = "Choose the bigger number!";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    final random = Random();
    setState(() {
      number1 = random.nextInt(100);
      do {
        number2 = random.nextInt(100);
      } while (number2 == number1);
    });
  }

  void checkAnswer(int selected, int other) {
    setState(() {
      if (selected > other) {
        score++;
        result = "✅ Correct!";
      } else {
        result = "❌ Wrong!";
      }
      // Add a delay before generating new numbers
      Future.delayed(const Duration(milliseconds: 1000), () {
        setState(() {
          generateNumbers();
          result = "Choose the bigger number!";
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bigger Number Game'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Score: $score',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            Text(
              result,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => checkAnswer(number1, number2),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 120),
                    textStyle: const TextStyle(fontSize: 32),
                  ),
                  child: Text("$number1"),
                ),
                ElevatedButton(
                  onPressed: () => checkAnswer(number2, number1),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 120),
                    textStyle: const TextStyle(fontSize: 32),
                  ),
                  child: Text("$number2"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
