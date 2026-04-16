import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  final String appChoiceImage;
  final String userChoiceImage;
  final String resultImage;
  final String resultText;

  const ResultPage({
    super.key,
    required this.appChoiceImage,
    required this.userChoiceImage,
    required this.resultImage,
    required this.resultText,
  });

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text(
          "Pedra, Papel, Tesoura",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _LabeledChoice(
            label: "Escolha do APP",
            imagePath: widget.appChoiceImage,
          ),
          const SizedBox(height: 28),
          _LabeledChoice(
            label: "Sua Escolha",
            imagePath: widget.userChoiceImage,
          ),
          const SizedBox(height: 24),
          Image.asset(
            widget.resultImage,
            width: 96,
            height: 96,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 8),
          Text(
            widget.resultText,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Center(
            child: ElevatedButton(
              onPressed: () {},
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
              child: const Text("Jogar novamente"),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledChoice extends StatefulWidget {
  final String label;
  final String imagePath;

  const _LabeledChoice({required this.label, required this.imagePath});

  @override
  State<_LabeledChoice> createState() => _LabeledChoiceState();
}

class _LabeledChoiceState extends State<_LabeledChoice> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(shape: BoxShape.circle),
          child: ClipOval(
            child: Image.asset(widget.imagePath, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          widget.label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
