import 'package:flutter/material.dart';
import 'package:jokenpoh/winScreen.dart';
import 'package:jokenpoh/widgets/CustomAppBar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jo ken poh',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromRGBO(246, 0, 125, 1.0),
        ),
      ),
      home: const MyHomePage(title: 'Pedra, papel e tesoura'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  _trocarTela(String escolhaPlayer) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            WinScreen(title: widget.title, escolhaUsuario: escolhaPlayer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  Image.asset('assets/images/bot.png', width: 100, height: 100),
                ],
              ),
              SizedBox(height: 16),
              Text(
                'Escolha do APP',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22),
              ),
              SizedBox(height: 100),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      _trocarTela('pedra');
                    },
                    child: Image.asset(
                      'assets/images/pedra.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      _trocarTela('papel');
                    },
                    child: Image.asset(
                      'assets/images/papel.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      _trocarTela('tesoura');
                    },
                    child: Image.asset(
                      'assets/images/tesoura.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
