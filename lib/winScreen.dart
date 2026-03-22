import 'dart:math';
import 'package:flutter/material.dart';
import 'package:jokenpoh/widgets/CustomAppBar.dart';

class WinScreen extends StatefulWidget {
  const WinScreen({
    super.key,
    required this.title,
    required this.escolhaUsuario,
  });

  final String title;
  final String escolhaUsuario;

  @override
  State<WinScreen> createState() => _WinScreenState();
}

_voltar(BuildContext context) {
  Navigator.pop(context);
}

class _WinScreenState extends State<WinScreen> {
  final List<Condicao> condicoes = [
    Condicao('venceu', 'assets/images/winIcon.png'),
    Condicao('perdeu', 'assets/images/aeyoIcon.png'),
    Condicao('empate', 'assets/images/buhIcon.png'),
  ];

  final Random random = Random();
  final List<String> opcoes = ['pedra', 'papel', 'tesoura'];

  String escolhaApp = '';
  String resultado = '';

  @override
  void initState() {
    super.initState();
    _randomEnemyChoice();
    _calcularResultado();
  }

  void _randomEnemyChoice() {
    escolhaApp = opcoes[random.nextInt(opcoes.length)];
  }

  void _calcularResultado() {
    String user = widget.escolhaUsuario;
    String app = escolhaApp;

    if (user == app) {
      resultado = 'empate';
    } else if ((user == 'pedra' && app == 'tesoura') ||
        (user == 'papel' && app == 'pedra') ||
        (user == 'tesoura' && app == 'papel')) {
      resultado = 'venceu';
    } else {
      resultado = 'perdeu';
    }
  }

  Condicao _getCondicaoAtual() {
    return condicoes.firstWhere((c) => c.nome == resultado);
  }

  @override
  Widget build(BuildContext context) {
    final condicaoAtual = _getCondicaoAtual();

    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/$escolhaApp.png',
                    width: 100,
                    height: 100,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Escolha do APP',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22),
              ),
              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/${widget.escolhaUsuario}.png',
                    width: 100,
                    height: 100,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Sua escolha',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22),
              ),
              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(condicaoAtual.imagem, width: 100, height: 100),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                resultado.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 18),

              ElevatedButton(
                onPressed: () => _voltar(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  backgroundColor: Color.fromRGBO(246, 0, 125, 1.0),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Jogar novamente',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Condicao {
  final String nome;
  final String imagem;

  Condicao(this.nome, this.imagem);
}
