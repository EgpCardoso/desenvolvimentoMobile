import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 48),
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: const DecorationImage(
                image: AssetImage("lib/assets/images/padrao.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Escolha do APP",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 100),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _ChoiceIcon(imagePath: "lib/assets/images/pedra.png"),
              const SizedBox(width: 16),
              const _ChoiceIcon(imagePath: "lib/assets/images/papel.png"),
              const SizedBox(width: 16),
              const _ChoiceIcon(imagePath: "lib/assets/images/tesoura.png"),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _ChoiceIcon extends StatefulWidget {
  final String imagePath;

  const _ChoiceIcon({required this.imagePath});

  @override
  State<_ChoiceIcon> createState() => _ChoiceIconState();
}

class _ChoiceIconState extends State<_ChoiceIcon> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 72,
      child: ClipOval(
        child: Image.asset(widget.imagePath, fit: BoxFit.contain),
      ),
    );
  }
}
