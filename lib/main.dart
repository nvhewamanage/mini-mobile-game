import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];
  final Random _random = Random();

  String userChoice = '';
  String computerChoice = '';
  String resultMessage = 'Make your move!';
  int userScore = 0;
  int computerScore = 0;

  void _play(String userPick) {
    String computerPick = choices[_random.nextInt(3)];
    String result = _determineWinner(userPick, computerPick);

    setState(() {
      userChoice = userPick;
      computerChoice = computerPick;
      resultMessage = result;

      if (result == 'You Win!') {
        userScore++;
      } else if (result == 'Computer Wins!') {
        computerScore++;
      }
    });
  }

  String _determineWinner(String user, String computer) {
    if (user == computer) return "It's a Draw!";
    if ((user == 'Rock' && computer == 'Scissors') ||
        (user == 'Scissors' && computer == 'Paper') ||
        (user == 'Paper' && computer == 'Rock')) {
      return 'You Win!';
    }
    return 'Computer Wins!';
  }

  void _resetGame() {
    setState(() {
      userChoice = '';
      computerChoice = '';
      resultMessage = 'Game Reset. Make your move!';
      userScore = 0;
      computerScore = 0;
    });
  }

  Color _getResultColor() {
    if (resultMessage == 'You Win!') return Colors.green;
    if (resultMessage == 'Computer Wins!') return Colors.red;
    if (resultMessage == "It's a Draw!") return Colors.orange;
    return Colors.black87;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Rock Paper Scissors',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Score Section
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Score',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('You: $userScore', style: const TextStyle(fontSize: 16)),
                    Text('Computer: $computerScore',
                        style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Choices Display
              Column(
                children: [
                  Text(
                    'Your Choice: $userChoice',
                    style: const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                  Text(
                    'Computer Choice: $computerChoice',
                    style: const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Result Message
              Text(
                resultMessage,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _getResultColor(),
                ),
              ),

              const SizedBox(height: 36),

              // Game Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: choices.map((choice) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ElevatedButton(
                      onPressed: () => _play(choice),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(choice,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              // Reset Button
              ElevatedButton(
                onPressed: _resetGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Reset Game',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}