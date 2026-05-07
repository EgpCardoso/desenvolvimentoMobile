import 'dart:math';

import 'package:flutter/material.dart';
import 'package:jokenpoh/result_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

enum GameChoice { pedra, papel, tesoura }

class GameRoundResult {
  final GameChoice appChoice;
  final GameChoice userChoice;
  final String resultText;
  final String resultImage;
  final bool userWon;
  final bool appWon;

  const GameRoundResult({
    required this.appChoice,
    required this.userChoice,
    required this.resultText,
    required this.resultImage,
    required this.userWon,
    required this.appWon,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Random _random = Random();

  int _userScore = 0;
  int _appScore = 0;
  int _drawScore = 0;

  void _play(GameChoice userChoice) {
    final appChoice = GameChoice.values[_random.nextInt(GameChoice.values.length)];
    final result = _resolveRound(userChoice, appChoice);

    setState(() {
      if (result.userWon) {
        _userScore++;
      } else if (result.appWon) {
        _appScore++;
      } else {
        _drawScore++;
      }
    });

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ResultPage(
          appChoiceImage: _imagePathForChoice(result.appChoice),
          userChoiceImage: _imagePathForChoice(result.userChoice),
          resultImage: result.resultImage,
          resultText: result.resultText,
          userScore: _userScore,
          appScore: _appScore,
          drawScore: _drawScore,
          onPlayAgain: () => Navigator.of(context).pop(),
          onResetScore: _resetScore,
        ),
      ),
    );
  }

  void _resetScore() {
    setState(() {
      _userScore = 0;
      _appScore = 0;
      _drawScore = 0;
    });
  }

  GameRoundResult _resolveRound(GameChoice userChoice, GameChoice appChoice) {
    if (userChoice == appChoice) {
      return GameRoundResult(
        appChoice: appChoice,
        userChoice: userChoice,
        resultText: 'Empatou!',
        resultImage: 'lib/assets/images/empate.png',
        userWon: false,
        appWon: false,
      );
    }

    final userWon =
        (userChoice == GameChoice.pedra && appChoice == GameChoice.tesoura) ||
        (userChoice == GameChoice.papel && appChoice == GameChoice.pedra) ||
        (userChoice == GameChoice.tesoura && appChoice == GameChoice.papel);

    return GameRoundResult(
      appChoice: appChoice,
      userChoice: userChoice,
      resultText: userWon ? 'Voce venceu!' : 'Voce perdeu!',
      resultImage: userWon
          ? 'lib/assets/images/ganhou.png'
          : 'lib/assets/images/perdeu.png',
      userWon: userWon,
      appWon: !userWon,
    );
  }

  String _imagePathForChoice(GameChoice choice) {
    switch (choice) {
      case GameChoice.pedra:
        return 'lib/assets/images/pedra.png';
      case GameChoice.papel:
        return 'lib/assets/images/papel.png';
      case GameChoice.tesoura:
        return 'lib/assets/images/tesoura.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text(
          'Pedra, Papel, Tesoura',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('lib/assets/images/padrao.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Escolha do APP',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _ScoreBoard(
                      userScore: _userScore,
                      appScore: _appScore,
                      drawScore: _drawScore,
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Escolha a sua jogada',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ChoiceIcon(
                          imagePath: 'lib/assets/images/pedra.png',
                          onTap: () => _play(GameChoice.pedra),
                        ),
                        const SizedBox(width: 16),
                        _ChoiceIcon(
                          imagePath: 'lib/assets/images/papel.png',
                          onTap: () => _play(GameChoice.papel),
                        ),
                        const SizedBox(width: 16),
                        _ChoiceIcon(
                          imagePath: 'lib/assets/images/tesoura.png',
                          onTap: () => _play(GameChoice.tesoura),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _resetScore,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text('Zerar placar'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ChoiceIcon extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;

  const _ChoiceIcon({required this.imagePath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: SizedBox(
        width: 72,
        height: 72,
        child: ClipOval(child: Image.asset(imagePath, fit: BoxFit.contain)),
      ),
    );
  }
}

class _ScoreBoard extends StatelessWidget {
  final int userScore;
  final int appScore;
  final int drawScore;

  const _ScoreBoard({
    required this.userScore,
    required this.appScore,
    required this.drawScore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ScoreItem(label: 'Voce', value: userScore),
          _ScoreItem(label: 'APP', value: appScore),
          _ScoreItem(label: 'Empates', value: drawScore),
        ],
      ),
    );
  }
}

class _ScoreItem extends StatelessWidget {
  final String label;
  final int value;

  const _ScoreItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(
          '$value',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
