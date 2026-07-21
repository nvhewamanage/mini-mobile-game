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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        useMaterial3: true,
        fontFamily: 'Roboto',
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

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];
  final Random _random = Random();

  String userChoice = '';
  String computerChoice = '';
  String resultMessage = 'Make your move!';
  int userScore = 0;
  int computerScore = 0;
  int drawScore = 0;

  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  static const Color kBg1 = Color(0xFF6C63FF);
  static const Color kBg2 = Color(0xFF3B2FD4);
  static const Color kWin = Color(0xFF17C964);
  static const Color kLose = Color(0xFFF31260);
  static const Color kDraw = Color(0xFFF5A524);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  IconData _iconFor(String choice) {
    switch (choice) {
      case 'Rock':
        return Icons.circle;
      case 'Paper':
        return Icons.description;
      case 'Scissors':
        return Icons.content_cut;
      default:
        return Icons.help_outline;
    }
  }

  String _emojiFor(String choice) {
    switch (choice) {
      case 'Rock':
        return '✊';
      case 'Paper':
        return '✋';
      case 'Scissors':
        return '✌️';
      default:
        return '❔';
    }
  }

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
      } else {
        drawScore++;
      }
    });

    _controller.forward(from: 0);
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
      resultMessage = 'Make your move!';
      userScore = 0;
      computerScore = 0;
      drawScore = 0;
    });
  }

  Color _getResultColor() {
    if (resultMessage == 'You Win!') return kWin;
    if (resultMessage == 'Computer Wins!') return kLose;
    if (resultMessage == "It's a Draw!") return kDraw;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool hasPlayed = userChoice.isNotEmpty;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kBg1, kBg2],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: size.height - 40),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'Rock · Paper · Scissors',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Best of luck!',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Scoreboard card
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _scoreTile('YOU', userScore, kWin, Icons.person),
                        _scoreDivider(),
                        _scoreTile('DRAW', drawScore, kDraw, Icons.remove),
                        _scoreDivider(),
                        _scoreTile('CPU', computerScore, kLose, Icons.memory),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // VS panel with choice avatars
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _choiceAvatar(
                        label: 'You',
                        choice: userChoice,
                        highlight: resultMessage == 'You Win!',
                      ),
                      Column(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              'VS',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      _choiceAvatar(
                        label: 'CPU',
                        choice: computerChoice,
                        highlight: resultMessage == 'Computer Wins!',
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Result banner
                  ScaleTransition(
                    scale: hasPlayed
                        ? Tween(begin: 0.7, end: 1.0).animate(_scaleAnim)
                        : const AlwaysStoppedAnimation(1.0),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: hasPlayed
                            ? _getResultColor().withOpacity(0.15)
                            : Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: hasPlayed
                              ? _getResultColor()
                              : Colors.white.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        resultMessage,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: hasPlayed ? _getResultColor() : Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'CHOOSE YOUR WEAPON',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Choice buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: choices.map((choice) {
                      final bool selected = userChoice == choice;
                      return GestureDetector(
                        onTap: () => _play(choice),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(color: kWin, width: 3)
                                : null,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: selected ? 18 : 10,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _emojiFor(choice),
                                style: const TextStyle(fontSize: 32),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                choice,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF3B2FD4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 36),

                  // Reset button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _resetGame,
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      label: const Text(
                        'Reset Game',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.white.withOpacity(0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _scoreDivider() {
    return Container(
      width: 1,
      height: 40,
      color: Colors.grey.shade300,
    );
  }

  Widget _scoreTile(String label, int score, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(
          '$score',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.grey.shade800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade500,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _choiceAvatar(
      {required String label, required String choice, required bool highlight}) {
    return Column(
      children: [
        Container(
          width: 76,
          height: 76,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            shape: BoxShape.circle,
            border: Border.all(
              color: highlight ? kWin : Colors.white.withOpacity(0.3),
              width: highlight ? 3 : 1.5,
            ),
          ),
          child: Text(
            choice.isEmpty ? '❔' : _emojiFor(choice),
            style: const TextStyle(fontSize: 34),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}