import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Frases do Dia',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDF8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF48B44E),
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Random _random = Random();

  final List<String> _frases = const [
    'O sucesso e a soma de pequenos esforcos repetidos dia apos dia.',
    'A persistencia e o caminho do exito.',
    'Nao espere por oportunidades, crie-as.',
    'O melhor modo de prever o futuro e cria-lo.',
    'Grandes jornadas comecam com um pequeno passo.',
    'Foco, forca e fe.',
    'Acredite em si mesmo e tudo sera possivel.',
    'Erros sao degraus para o sucesso.',
    'Sua unica limitacao e aquela que voce impoe em sua mente.',
    'Trabalhe duro em silencio e deixe o sucesso fazer barulho.',
    'De o seu melhor todos os dias.',
    'A disciplina vence o talento quando o talento nao tem disciplina.',
    'Sonhe alto, comece pequeno, mas comece agora.',
    'A vida e 10% o que acontece e 90% como voce reage.',
    'Seja a mudanca que voce deseja ver no mundo.',
    'Coragem nao e a ausencia de medo, mas o triunfo sobre ele.',
    'Feito e melhor que perfeito.',
    'A paciencia e uma virtude dos fortes.',
    'Tudo o que voce sempre quis esta do outro lado do medo.',
    'Nao pare ate se orgulhar de si mesmo.',
    'O conhecimento e a unica coisa que ninguem pode tirar de voce.',
    'A simplicidade e o ultimo grau de sofisticacao.',
    'Viva o hoje, pois o ontem ja passou e o amanha e incerto.',
    'Transforme seus obstaculos em oportunidades.',
    'A criatividade e a inteligencia se divertindo.',
    'O aprendizado e continuo.',
    'Seja grato pelo que tem enquanto busca o que quer.',
    'Mantenha os olhos nas estrelas e os pes no chao.',
    'A sorte favorece os audazes.',
    'Cada dia e uma nova chance de ser melhor.',
    'Resiliencia e a chave para superar desafios.',
    'O tempo e o nosso recurso mais valioso.',
    'Pense fora da caixa.',
    'Codificar e transformar cafe em solucoes.',
    'Menos codigo, mais funcionalidade.',
    'Busque sempre a excelencia.',
    'Onde ha vontade, ha um caminho.',
    'Desafie-se a sair da zona de conforto.',
    'A mente que se abre a uma nova ideia jamais volta ao seu tamanho original.',
    'Nada e impossivel para quem acredita.',
    'A consistencia e o que transforma o comum em extraordinario.',
    'Aproveite cada momento da jornada.',
    'A inovacao distingue um lider de um seguidor.',
    'Seja luz por onde passar.',
    'O fracasso e apenas a oportunidade de comecar de novo com mais inteligencia.',
    'Aprenda com o passado, viva o presente, planeje o futuro.',
    'Gentileza gera gentileza.',
    'Siga sua paixao.',
    'A atitude e uma pequena coisa que faz uma grande diferenca.',
    'Nunca desista dos seus sonhos.',
  ];

  String _textoTela = 'Clique abaixo para gerar uma frase!';

  void _alterarTexto() {
    setState(() {
      _textoTela = _frases[_random.nextInt(_frases.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('frases do dia'),
        actions: const [
          _CornerRibbon(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              const SizedBox(height: 48),
              Center(
                child: Image.asset(
                  'lib/assets/logo.png',
                  width: 180,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 72),
              Text(
                _textoTela,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 120,
                height: 42,
                child: ElevatedButton(
                  onPressed: _alterarTexto,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF48B44E),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Nova Frase',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}

class _CornerRibbon extends StatelessWidget {
  const _CornerRibbon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            right: -8,
            child: Transform.rotate(
              angle: pi / 4,
              child: Container(
                width: 58,
                height: 12,
                color: const Color(0xFFB53A2D),
                alignment: Alignment.center,
                child: const Text(
                  'Debug',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
