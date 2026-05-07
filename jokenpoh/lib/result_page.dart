import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String appChoiceImage;
  final String userChoiceImage;
  final String resultImage;
  final String resultText;
  final int userScore;
  final int appScore;
  final int drawScore;
  final VoidCallback onPlayAgain;
  final VoidCallback onResetScore;

  const ResultPage({
    super.key,
    required this.appChoiceImage,
    required this.userChoiceImage,
    required this.resultImage,
    required this.resultText,
    required this.userScore,
    required this.appScore,
    required this.drawScore,
    required this.onPlayAgain,
    required this.onResetScore,
  });

  void _resetAndReturn(BuildContext context) {
    onResetScore();
    Navigator.of(context).pop();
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _LabeledChoice(
                      label: 'Escolha do APP',
                      imagePath: appChoiceImage,
                    ),
                    const SizedBox(height: 28),
                    _LabeledChoice(
                      label: 'Sua Escolha',
                      imagePath: userChoiceImage,
                    ),
                    const SizedBox(height: 24),
                    Image.asset(
                      resultImage,
                      width: 96,
                      height: 96,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      resultText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _ScoreBoard(
                      userScore: userScore,
                      appScore: appScore,
                      drawScore: drawScore,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: onPlayAgain,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(fontSize: 14),
                      ),
                      child: const Text('Jogar novamente'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => _resetAndReturn(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(fontSize: 14),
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

class _LabeledChoice extends StatelessWidget {
  final String label;
  final String imagePath;

  const _LabeledChoice({required this.label, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 110,
          height: 110,
          child: ClipOval(child: Image.asset(imagePath, fit: BoxFit.contain)),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ],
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
