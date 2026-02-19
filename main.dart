import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceAppChallenge());
}

class DiceAppChallenge extends StatelessWidget {
  const DiceAppChallenge({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Two Dice Challenge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const DiceHomePage(),
    );
  }
}

class DiceHomePage extends StatefulWidget {
  const DiceHomePage({super.key});

  @override
  State<DiceHomePage> createState() => _DiceHomePageState();
}

class _DiceHomePageState extends State<DiceHomePage> {
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;
  final Random random = Random();

  void rollDice() {
    setState(() {
      leftDiceNumber = random.nextInt(6) + 1;
      rightDiceNumber = random.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = leftDiceNumber + rightDiceNumber;

    // --- LOGIC FOR JACKPOT ---
    Color displayColor;
    String displayText;

    if (total == 7) {
      displayColor = Colors.green;
      displayText = "YOU WON THE JACKPOT!";
    } else {
      displayText = "Total: $total";
      // Keep your existing logic for other numbers
      displayColor = switch (total) {
        > 7 => Colors.blue,
        < 7 => Colors.red,
        _ => Colors.yellow, 
      };
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Two Dice Challenge"),
        centerTitle: true,
        backgroundColor: total == 7 ? Colors.green : null,
        foregroundColor: total == 7 ? Colors.white : null,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dice Display Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset('assets/images/dice$leftDiceNumber.jpg'),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset('assets/images/dice$rightDiceNumber.jpg'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            // Result Display
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
              decoration: BoxDecoration(
                color: displayColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: displayColor,
                  width: total == 7 ? 3 : 1, // Thicker border for Jackpot
                ),
              ),
              child: Text(
                displayText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: total == 7 ? 26 : 32, // Adjust size for long text
                  fontWeight: FontWeight.w900,
                  color: displayColor,
                ),
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Action Button
            ElevatedButton(
              onPressed: rollDice,
              style: ElevatedButton.styleFrom(
                backgroundColor: total == 7 ? Colors.green : Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                elevation: 5,
              ),
              child: const Text(
                'Roll Dice',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}