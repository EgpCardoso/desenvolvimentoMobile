import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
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
          _LabeledChoice(label: "Escolha do APP", imagePath: appChoiceImage),
          const SizedBox(height: 28),
          _LabeledChoice(label: "Sua Escolha", imagePath: userChoiceImage),
          const SizedBox(height: 24),
          Image.asset(resultImage, width: 96, height: 96, fit: BoxFit.contain),
          const SizedBox(height: 8),
          Text(
            resultText,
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

class _LabeledChoice extends StatelessWidget {
  final String label;
  final String imagePath;

  const _LabeledChoice({required this.label, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade400, width: 2),
          ),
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
